"""Quick-look: run YOLO, SAM, DINOv2, and unsupervised k-means on one image.

Usage:
    python3 vision_zoo_demo.py [path/to/image.jpg]

Defaults to inputs/cat.jpg. Writes outputs/comparison.png and outputs/notes.md.
CPU-only, smallest checkpoints. Each model is wrapped in try/except so a single
failure doesn't kill the rest of the run.
"""

from __future__ import annotations

import os
import sys
import time
import traceback
from pathlib import Path

import numpy as np
from PIL import Image
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import matplotlib.patches as mpatches

REPO = Path(__file__).resolve().parent
DEFAULT_IMG = REPO / "inputs" / "cat.jpg"
OUT_DIR = REPO / "outputs"
OUT_PNG = OUT_DIR / "comparison.png"
OUT_MD = OUT_DIR / "notes.md"

MAX_SIDE = 768  # resize the long edge to this for speed


def load_image(path: Path) -> tuple[Image.Image, np.ndarray]:
    img = Image.open(path).convert("RGB")
    w, h = img.size
    scale = MAX_SIDE / max(w, h)
    if scale < 1.0:
        img = img.resize((int(w * scale), int(h * scale)), Image.LANCZOS)
    return img, np.asarray(img)


# ---------------------------------------------------------------------------
# YOLO
# ---------------------------------------------------------------------------
def run_yolo(img: Image.Image) -> tuple[np.ndarray, str]:
    from ultralytics import YOLO

    t0 = time.time()
    model = YOLO("yolov8n.pt")
    res = model.predict(np.asarray(img), verbose=False)[0]
    overlay = res.plot()  # BGR
    overlay = overlay[:, :, ::-1].copy()  # -> RGB
    dt = time.time() - t0

    names = res.names
    detections = []
    if res.boxes is not None and len(res.boxes) > 0:
        for cls, conf in zip(res.boxes.cls.tolist(), res.boxes.conf.tolist()):
            detections.append(f"{names[int(cls)]} ({conf:.2f})")
    note = (
        f"YOLOv8n (~6 MB, COCO). Ran in {dt:.1f}s. "
        f"Detections: {', '.join(detections) if detections else 'none'}."
    )
    return overlay, note


# ---------------------------------------------------------------------------
# SAM (auto mask generator via ultralytics SAM2 -> fall back to MobileSAM)
# ---------------------------------------------------------------------------
def run_sam(img: Image.Image) -> tuple[np.ndarray, str]:
    from ultralytics import SAM

    t0 = time.time()
    model_name = None
    last_err = None
    for candidate in ("mobile_sam.pt", "sam2.1_b.pt", "sam_b.pt"):
        try:
            model = SAM(candidate)
            model_name = candidate
            break
        except Exception as e:  # network / checksum / unavailable
            last_err = e
    if model_name is None:
        raise RuntimeError(f"could not load any SAM checkpoint: {last_err}")

    res = model(np.asarray(img), verbose=False)[0]
    dt_inf = time.time() - t0

    arr = np.asarray(img).astype(np.float32)
    overlay = arr.copy()
    n_masks = 0
    if res.masks is not None and res.masks.data is not None:
        masks = res.masks.data.cpu().numpy()  # (N, H, W) booleans
        n_masks = masks.shape[0]
        rng = np.random.default_rng(0)
        for m in masks:
            color = rng.integers(50, 255, size=3).astype(np.float32)
            overlay[m > 0.5] = 0.45 * overlay[m > 0.5] + 0.55 * color
    overlay = np.clip(overlay, 0, 255).astype(np.uint8)

    note = (
        f"SAM ({model_name}). Ran in {dt_inf:.1f}s. "
        f"Auto-mask-generator returned {n_masks} masks. "
        f"No prompts, no class labels — pure 'what are the things' segmentation."
    )
    return overlay, note


# ---------------------------------------------------------------------------
# DINOv2 — shared feature extraction, then PCA viz + k-means seg
# ---------------------------------------------------------------------------
def run_dinov2_features(img: Image.Image):
    import torch
    from transformers import AutoImageProcessor, AutoModel

    t0 = time.time()
    name = "facebook/dinov2-small"
    processor = AutoImageProcessor.from_pretrained(name)
    model = AutoModel.from_pretrained(name).eval()

    inputs = processor(images=img, return_tensors="pt")
    with torch.no_grad():
        out = model(**inputs)
    # last_hidden_state: (1, 1+P, D). Drop CLS.
    tokens = out.last_hidden_state[0, 1:, :].cpu().numpy()  # (P, D)

    # Figure out the patch grid from the processed image size and patch size 14.
    pix = inputs["pixel_values"]
    _, _, H, W = pix.shape
    patch = model.config.patch_size  # 14
    gh, gw = H // patch, W // patch
    assert gh * gw == tokens.shape[0], (gh, gw, tokens.shape)
    dt = time.time() - t0
    return tokens, gh, gw, dt, name


def viz_dinov2_pca(img: Image.Image, tokens, gh, gw) -> np.ndarray:
    from sklearn.decomposition import PCA

    pca = PCA(n_components=3, random_state=0)
    proj = pca.fit_transform(tokens)  # (P, 3)
    proj -= proj.min(axis=0)
    denom = proj.max(axis=0)
    denom[denom == 0] = 1
    proj /= denom
    pca_img = proj.reshape(gh, gw, 3)
    pca_img = (pca_img * 255).astype(np.uint8)
    pca_img = np.asarray(
        Image.fromarray(pca_img).resize(img.size, Image.BILINEAR)
    )
    base = np.asarray(img).astype(np.float32)
    overlay = (0.4 * base + 0.6 * pca_img.astype(np.float32))
    return np.clip(overlay, 0, 255).astype(np.uint8)


def viz_dinov2_kmeans(img: Image.Image, tokens, gh, gw, k: int = 5) -> tuple[np.ndarray, np.ndarray]:
    from sklearn.cluster import KMeans

    km = KMeans(n_clusters=k, n_init=10, random_state=0)
    labels = km.fit_predict(tokens)  # (P,)
    seg = labels.reshape(gh, gw).astype(np.uint8)
    # Upsample with NEAREST so cluster boundaries stay crisp.
    seg_full = np.asarray(
        Image.fromarray(seg).resize(img.size, Image.NEAREST)
    )
    cmap = plt.get_cmap("tab10")
    colors = (cmap(np.arange(k))[:, :3] * 255).astype(np.uint8)
    color_seg = colors[seg_full]
    base = np.asarray(img).astype(np.float32)
    overlay = (0.45 * base + 0.55 * color_seg.astype(np.float32))
    return np.clip(overlay, 0, 255).astype(np.uint8), colors


# ---------------------------------------------------------------------------
def main():
    src = Path(sys.argv[1]) if len(sys.argv) > 1 else DEFAULT_IMG
    if not src.exists():
        sys.exit(f"input image not found: {src}")
    OUT_DIR.mkdir(parents=True, exist_ok=True)

    img, _ = load_image(src)
    print(f"loaded {src} -> {img.size}")

    panels: list[tuple[str, np.ndarray | None, str]] = [
        ("Original", np.asarray(img), f"Input: {src.name} resized to {img.size}.")
    ]
    legend_handles = None

    # YOLO
    try:
        ov, note = run_yolo(img)
        panels.append(("YOLOv8n — detection", ov, note))
        print("YOLO ok")
    except Exception as e:
        traceback.print_exc()
        panels.append(("YOLOv8n — detection", None, f"skipped: {e}"))

    # SAM
    try:
        ov, note = run_sam(img)
        panels.append(("SAM — auto masks", ov, note))
        print("SAM ok")
    except Exception as e:
        traceback.print_exc()
        panels.append(("SAM — auto masks", None, f"skipped: {e}"))

    # DINOv2 once, then two views
    try:
        tokens, gh, gw, dt, dname = run_dinov2_features(img)
        print(f"DINOv2 features ok ({dt:.1f}s, grid {gh}x{gw})")
        try:
            pca_overlay = viz_dinov2_pca(img, tokens, gh, gw)
            panels.append((
                "DINOv2 — PCA(3) of patch tokens",
                pca_overlay,
                f"{dname}, features in {dt:.1f}s. "
                f"PCA-3 of {tokens.shape[0]} patch tokens, mapped to RGB. "
                f"Self-supervised, never told what a 'cat' is.",
            ))
        except Exception as e:
            traceback.print_exc()
            panels.append(("DINOv2 — PCA(3) of patch tokens", None, f"skipped: {e}"))
        try:
            km_overlay, colors = viz_dinov2_kmeans(img, tokens, gh, gw, k=5)
            handles = [
                mpatches.Patch(color=np.array(c) / 255.0, label=f"cluster {i}")
                for i, c in enumerate(colors)
            ]
            legend_handles = handles
            panels.append((
                "Unsupervised — k=5 KMeans on DINOv2 features",
                km_overlay,
                "KMeans (k=5) over the DINOv2 patch tokens, upsampled to image "
                "resolution. No labels were used at any point — the regions "
                "emerge from the self-supervised features alone.",
            ))
        except Exception as e:
            traceback.print_exc()
            panels.append((
                "Unsupervised — k=5 KMeans on DINOv2 features", None, f"skipped: {e}"
            ))
    except Exception as e:
        traceback.print_exc()
        for title in (
            "DINOv2 — PCA(3) of patch tokens",
            "Unsupervised — k=5 KMeans on DINOv2 features",
        ):
            panels.append((title, None, f"skipped: {e}"))

    # 2x3 figure
    fig, axes = plt.subplots(2, 3, figsize=(15, 10))
    for ax, (title, im, _note) in zip(axes.flat, panels):
        ax.set_title(title, fontsize=11)
        if im is None:
            ax.text(0.5, 0.5, "(skipped)", ha="center", va="center")
            ax.set_xticks([]); ax.set_yticks([])
        else:
            ax.imshow(im)
            ax.axis("off")
    # 6th cell: legend if we have one, else blank
    if len(panels) < 6:
        for ax in list(axes.flat)[len(panels):]:
            ax.axis("off")
    if legend_handles is not None:
        ax = axes.flat[5] if len(panels) <= 5 else None
        # If 5 image panels + we want legend in the 6th slot:
        if len(panels) == 5:
            axes.flat[5].axis("off")
            axes.flat[5].legend(handles=legend_handles, loc="center", fontsize=10,
                                title="KMeans clusters")
    fig.suptitle(f"Vision-model quick-look on {src.name}", fontsize=14)
    fig.tight_layout()
    fig.savefig(OUT_PNG, dpi=130, bbox_inches="tight")
    print(f"wrote {OUT_PNG}")

    # notes.md
    lines = [
        f"# vision_zoo_demo notes — {src.name}",
        "",
        f"Image: `{src}` (resized long edge to {MAX_SIDE}px).",
        "",
    ]
    for title, _im, note in panels:
        lines.append(f"## {title}")
        lines.append("")
        lines.append(note)
        lines.append("")
    OUT_MD.write_text("\n".join(lines))
    print(f"wrote {OUT_MD}")


if __name__ == "__main__":
    main()

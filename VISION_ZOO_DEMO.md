# vision_zoo_demo — local runbook

A self-contained guide for running `vision_zoo_demo.py` on your own machine
(no container, no shared filesystem). One Python script puts YOLO, SAM,
DINOv2, and an unsupervised k-means side-by-side on a single image, then
writes a comparison PNG plus a short markdown writeup.

CPU-only, smallest checkpoints. Cold cache → PNG in roughly 5–10 minutes.

---

## 0. Prerequisites

- **Python 3.10+** (3.11 or 3.12 fine; the repo was tested on 3.11).
- **~2 GB free disk** (Torch CPU wheels ≈ 200 MB, model checkpoints + HF cache ≈ 700 MB, rest is libs).
- **Internet access** the first time you run it (to download YOLO, SAM, and DINOv2 weights). Subsequent runs are offline.
- **No GPU required.** If you have one, the script will still run on CPU by default; GPU acceleration is not wired up here on purpose to keep the script trivial.

---

## 1. Get the code

```bash
git clone https://github.com/mmaggitti/visual-intelligence.git
cd visual-intelligence
git checkout claude/vision-models-comparison-ZN71A
```

You should see `vision_zoo_demo.py` at the repo root. The branch already
has `.gitignore` set up to skip `inputs/`, `outputs/`, model weights, and
the HuggingFace cache so you won't accidentally commit large files.

---

## 2. Set up a Python environment

A venv is strongly recommended (the script pulls in Torch and friends):

```bash
python3 -m venv .venv
source .venv/bin/activate          # macOS/Linux
# .venv\Scripts\activate           # Windows PowerShell

pip install --upgrade pip
```

Then install dependencies. Pick **one** of the install lines depending on your OS:

**macOS / Linux (CPU-only Torch):**
```bash
pip install torch torchvision --index-url https://download.pytorch.org/whl/cpu
pip install ultralytics transformers pillow numpy scikit-learn matplotlib
```

**Windows or any system where the CPU index is annoying:**
```bash
pip install torch torchvision
pip install ultralytics transformers pillow numpy scikit-learn matplotlib
```

(Either is fine — the second pulls a slightly larger wheel but works
everywhere.)

Sanity-check:
```bash
python -c "import torch, ultralytics, transformers, sklearn, matplotlib, PIL, numpy; \
           print('all imports ok, torch', torch.__version__)"
```

---

## 3. Drop your image in

The script defaults to `inputs/cat.jpg` relative to the repo root.

```bash
mkdir -p inputs outputs
# Then save your image as inputs/cat.jpg however you like:
#   - drag-drop in your file manager
#   - cp ~/Downloads/cat.jpg inputs/cat.jpg
#   - curl -L 'https://example.com/cat.jpg' -o inputs/cat.jpg
```

If you want to use a different filename or location, just pass it as the
first argument when you run the script (see Step 4).

---

## 4. Run

```bash
python vision_zoo_demo.py
# or, with a custom path:
python vision_zoo_demo.py path/to/your_image.jpg
```

**First run** downloads:
- `yolov8n.pt` (~6 MB) — into the working directory, courtesy of `ultralytics`.
- A SAM checkpoint — the script tries `mobile_sam.pt` (~40 MB) first, then `sam2.1_b.pt` (~150 MB), then `sam_b.pt` (~375 MB), and uses whichever it can fetch.
- `facebook/dinov2-small` (~85 MB) — into your HuggingFace cache (`~/.cache/huggingface`).

You'll see a stream of stdout like:
```
loaded inputs/cat.jpg -> (768, 614)
YOLO ok
SAM ok
DINOv2 features ok (8.3s, grid 54x43)
wrote outputs/comparison.png
wrote outputs/notes.md
```

**Subsequent runs** skip every download and finish in ~30–60 s on CPU.

---

## 5. What you get

- **`outputs/comparison.png`** — a 2×3 figure:
  1. Original image.
  2. **YOLOv8n** detections — boxes labeled with COCO class + confidence (the cat should land in here).
  3. **SAM** auto-mask-generator — every "thing" the model finds, colored randomly.
  4. **DINOv2 PCA(3)** of patch tokens, mapped to RGB and overlaid on the image. The famous "what does a self-supervised model see" visualization.
  5. **Unsupervised k=5 KMeans** on those same DINOv2 patch tokens, upsampled to image resolution. Coherent regions appear (cat / post / wall / picture) without anyone ever telling the model what those things are.
  6. Color legend for the cluster IDs.

- **`outputs/notes.md`** — one short paragraph per panel: model name, runtime, what it detected/clustered, and one limitation worth knowing.

---

## 6. Tuning knobs (in `vision_zoo_demo.py`)

If you feel like poking at it:

| Knob | Where | Effect |
|---|---|---|
| `MAX_SIDE = 768` | top of file | Long-edge resize. Drop to 512 for ~2× speed; raise to 1024 for finer SAM masks at higher cost. |
| `viz_dinov2_kmeans(..., k=5)` | inside `main()` call | Number of unsupervised clusters. Try k=3 for "subject vs background vs floor" or k=8 for finer parts. |
| `name = "facebook/dinov2-small"` | in `run_dinov2_features` | Swap to `dinov2-base` (~330 MB, ~4× slower) or `dinov2-large` for richer features. |
| YOLO checkpoint `"yolov8n.pt"` | in `run_yolo` | Try `yolov8s.pt` / `yolov8m.pt` for higher accuracy and slower inference. |
| SAM candidate list | in `run_sam` | Reorder if you specifically want SAM2 first instead of MobileSAM. |

---

## 7. Troubleshooting

**`ModuleNotFoundError: torch`** — the venv isn't active. Re-run `source .venv/bin/activate` and `pip install ...` again.

**SSL / certificate errors during model download** — usually a corporate proxy. Either set `HTTPS_PROXY` in your shell or download the checkpoint files manually from the ultralytics / huggingface release pages and place them where the libraries expect.

**`could not load any SAM checkpoint`** — your network blocked all three SAM downloads. Easiest fix: download `mobile_sam.pt` from the [ultralytics release page](https://github.com/ultralytics/assets/releases) and drop it in the repo root, then rerun.

**Slow on CPU** — DINOv2 PCA / k-means is the slowest stage at ~10–20 s. Lower `MAX_SIDE` first; switching to `dinov2-small` is already the smallest checkpoint.

**Matplotlib backend errors on a headless box** — the script forces `Agg` so it should be fine. If you still hit issues, run with `MPLBACKEND=Agg python vision_zoo_demo.py`.

**Nothing appears in YOLO panel** — the cat is in COCO, so it should always detect. If your image has no COCO objects at all, expect "Detections: none" in the notes.

---

## 8. Cleanup / hygiene

The `.gitignore` on this branch already blocks `inputs/`, `outputs/`, `*.pt`, and `.cache/`, so you can re-run freely without polluting the repo. To start fully fresh:

```bash
rm -rf inputs/ outputs/ *.pt
rm -rf ~/.cache/huggingface  # only if you want to free that space too
```

---

## 9. What the script is actually doing (one paragraph)

YOLO is a supervised COCO detector — it draws boxes for the 80 classes it was trained on. SAM is a class-agnostic segmenter — it knows "thing-ness," not what the things are. DINOv2 is a self-supervised feature extractor — it never saw a label, but its patch features encode enough structure that (a) projecting them to 3 dims with PCA gives a meaningful color overlay and (b) clustering them with plain k-means gives you a coarse semantic segmentation for free. The four panels together show how much "vision" you can get from very different supervision regimes on the same image.

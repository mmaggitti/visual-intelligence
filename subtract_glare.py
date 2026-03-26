#!/usr/bin/env python3
"""
Image Subtraction Script — Isolate Glare
Aligns two images using feature matching (ORB), then subtracts
the clean reference from the photo to reveal glare artifacts.
"""

import cv2
import numpy as np
import sys
import os

def load_grayscale(path):
    img = cv2.imread(path)
    if img is None:
        sys.exit(f"Error: Cannot load image '{path}'")
    gray = cv2.cvtColor(img, cv2.COLOR_BGR2GRAY)
    return img, gray

def feature_align(photo_gray, ref_gray, ref_color):
    """Align reference image to photo using ORB feature matching."""
    orb = cv2.ORB_create(nfeatures=5000)
    kp1, des1 = orb.detectAndCompute(photo_gray, None)
    kp2, des2 = orb.detectAndCompute(ref_gray, None)

    if des1 is None or des2 is None:
        sys.exit("Error: Could not detect features in one or both images.")

    bf = cv2.BFMatcher(cv2.NORM_HAMMING, crossCheck=False)
    matches = bf.knnMatch(des2, des1, k=2)

    # Lowe's ratio test
    good = []
    for m, n in matches:
        if m.distance < 0.75 * n.distance:
            good.append(m)

    print(f"Feature matches found: {len(good)}")

    if len(good) < 10:
        print("Warning: Few feature matches. Falling back to resize alignment.")
        h, w = photo_gray.shape[:2]
        ref_aligned_gray = cv2.resize(ref_gray, (w, h), interpolation=cv2.INTER_AREA)
        ref_aligned_color = cv2.resize(ref_color, (w, h), interpolation=cv2.INTER_AREA)
        return ref_aligned_gray, ref_aligned_color, None

    src_pts = np.float32([kp2[m.queryIdx].pt for m in good]).reshape(-1, 1, 2)
    dst_pts = np.float32([kp1[m.trainIdx].pt for m in good]).reshape(-1, 1, 2)

    M, mask = cv2.findHomography(src_pts, dst_pts, cv2.RANSAC, 5.0)
    inliers = mask.ravel().sum() if mask is not None else 0
    print(f"Homography inliers: {inliers}")

    h, w = photo_gray.shape[:2]
    ref_aligned_color = cv2.warpPerspective(ref_color, M, (w, h))
    ref_aligned_gray = cv2.warpPerspective(ref_gray, M, (w, h))

    return ref_aligned_gray, ref_aligned_color, M

def isolate_glare(photo_gray, ref_aligned_gray):
    """Subtract reference from photo to isolate glare."""
    # Normalize both images to similar brightness range
    photo_norm = cv2.normalize(photo_gray, None, 0, 255, cv2.NORM_MINMAX)
    ref_norm = cv2.normalize(ref_aligned_gray, None, 0, 255, cv2.NORM_MINMAX)

    # Absolute difference — shows all differences
    abs_diff = cv2.absdiff(photo_norm, ref_norm)

    # Glare is typically BRIGHTER in the photo than the reference.
    # So photo - reference (clamped) highlights glare specifically.
    glare_only = cv2.subtract(photo_norm, ref_norm)

    # Enhance contrast of the glare result
    glare_enhanced = cv2.normalize(glare_only, None, 0, 255, cv2.NORM_MINMAX)
    abs_diff_enhanced = cv2.normalize(abs_diff, None, 0, 255, cv2.NORM_MINMAX)

    return abs_diff_enhanced, glare_enhanced

def main():
    script_dir = os.path.dirname(os.path.abspath(__file__))

    photo_path = os.path.join(script_dir, "photo_with_glare.png")
    ref_path = os.path.join(script_dir, "clean_reference.png")

    if not os.path.exists(photo_path) or not os.path.exists(ref_path):
        print("Please place your images in the script directory:")
        print(f"  Photo with glare:  {photo_path}")
        print(f"  Clean reference:   {ref_path}")
        sys.exit(1)

    print("Loading images...")
    photo_color, photo_gray = load_grayscale(photo_path)
    ref_color, ref_gray = load_grayscale(ref_path)
    print(f"  Photo size: {photo_gray.shape[1]}x{photo_gray.shape[0]}")
    print(f"  Reference size: {ref_gray.shape[1]}x{ref_gray.shape[0]}")

    print("Aligning reference to photo using feature matching...")
    ref_aligned_gray, ref_aligned_color, homography = feature_align(
        photo_gray, ref_gray, ref_color
    )

    print("Subtracting to isolate glare...")
    abs_diff, glare_only = isolate_glare(photo_gray, ref_aligned_gray)

    # Save results
    out_dir = os.path.join(script_dir, "output")
    os.makedirs(out_dir, exist_ok=True)

    abs_diff_path = os.path.join(out_dir, "absolute_difference.png")
    glare_path = os.path.join(out_dir, "glare_isolated.png")
    aligned_ref_path = os.path.join(out_dir, "aligned_reference.png")
    overlay_path = os.path.join(out_dir, "overlay_comparison.png")

    cv2.imwrite(abs_diff_path, abs_diff)
    cv2.imwrite(glare_path, glare_only)
    cv2.imwrite(aligned_ref_path, ref_aligned_gray)

    # Create a side-by-side comparison
    h, w = photo_gray.shape[:2]
    comparison = np.hstack([
        photo_gray,
        ref_aligned_gray,
        abs_diff,
        glare_only,
    ])
    comp_path = os.path.join(out_dir, "comparison_strip.png")
    cv2.imwrite(comp_path, comparison)

    print(f"\nResults saved to {out_dir}/:")
    print(f"  absolute_difference.png  — All differences between the two images")
    print(f"  glare_isolated.png       — Glare only (bright areas in photo not in reference)")
    print(f"  aligned_reference.png    — The reference after alignment")
    print(f"  comparison_strip.png     — Side-by-side: photo | aligned ref | abs diff | glare")

if __name__ == "__main__":
    main()

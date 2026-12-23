#!/usr/bin/env python3
"""Golden model of the ACMLC/CAC approximate multiplier + PSNR measurement.
Usage:
    python accuracy_check.py              # NMED/MRED on 1M random vectors
    python accuracy_check.py i1.png i2.png  # PSNR of pixel-wise image product
"""
import sys
import numpy as np

DROP = {(0,4),(0,5),(0,6),(0,7),(1,7)}   # ignored X4 input of each ACMLC

def approx_mul8(a, b):
    colv = [[] for _ in range(16)]
    for i in range(8):
        for j in range(8):
            if (i + j) >= 4 and (i, j) not in DROP:
                colv[i + j].append((a >> i & 1) & (b >> j & 1))
    for m in range(4, 15):
        if 4 <= m <= 8 and len(colv[m]) >= 4:        # ACMLC
            x1,x2,x3,x4 = colv[m][:4]; colv[m] = colv[m][4:]
            colv[m].append(1); colv[m+1].append((x1 & x3) | x2)
        if m == 8 and len(colv[m]) >= 4:             # CAC (Carry = 1)
            x1,x2,x3,x4 = colv[m][:4]; colv[m] = colv[m][4:]
            colv[m].append(((x1 & x2) & (x3 | x4)) | (x3 & x4)); colv[9].append(1)
        while len(colv[m]) >= 3:                     # exact FAs
            x1,x2,x3 = colv[m][:3]; colv[m] = colv[m][3:]
            colv[m].append(x1 ^ x2 ^ x3)
            colv[m+1].append((x1 & x2) | (x2 & x3) | (x1 & x3))
        if len(colv[m]) == 2:                        # exact HA
            x1,x2 = colv[m]; colv[m] = [x1 ^ x2]; colv[m+1].append(x1 & x2)
    p = 0b0110
    for m in range(4, 16):
        p |= colv[m][0] << m
    return p

if __name__ == "__main__":
    if len(sys.argv) == 3:   # image multiplication (Sec. IV-C)
        from PIL import Image
        i1 = np.array(Image.open(sys.argv[1]).convert("L"))
        i2 = np.array(Image.open(sys.argv[2]).convert("L"))
        ex = i1.astype(np.uint32) * i2.astype(np.uint32)
        ap = np.array([approx_mul8(x, y) for x, y in
                       zip(i1.ravel(), i2.ravel())]).reshape(ex.shape)
        mse = np.mean((ex.astype(float) - ap.astype(float))**2)
        psnr = 10 * np.log10((255*255)**2 / mse)
        print(f"PSNR = {psnr:.2f} dB  (paper Table IV: ~40.2 dB)")
    else:                    # NMED / MRED on 1M random vectors
        rng = np.random.default_rng(42)
        a = rng.integers(0, 256, 1_000_000); b = rng.integers(0, 256, 1_000_000)
        ex = a.astype(np.uint32) * b.astype(np.uint32)
        ap = np.array([approx_mul8(x, y) for x, y in zip(a, b)])
        ed = np.abs(ap.astype(np.int64) - ex.astype(np.int64))
        print(f"NMED = {ed.mean()/65536:.4e}")
        print(f"MRED = {(ed/np.maximum(ex,1)).mean():.4e}")
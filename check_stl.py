#!/usr/bin/env python3
"""ASCII STL の外寸・閉じた形状・体積を確かめる。合格で 0、不合格で 1。

外寸の既定値は作者の個体の値。build.sh は stand.scad から計算した値を渡す。
"""
# SPDX-License-Identifier: MIT
import argparse
import re
import sys
from collections import Counter

VERTEX = re.compile(r"^\s*vertex\s+(\S+)\s+(\S+)\s+(\S+)")


def read_triangles(path):
    verts = []
    with open(path, encoding="ascii", errors="replace") as f:
        for line in f:
            m = VERTEX.match(line)
            if m:
                verts.append(tuple(round(float(v), 6) for v in m.groups()))
    if not verts or len(verts) % 3:
        raise ValueError(f"ASCII STL として読めない（vertex 行 {len(verts)} 個）")
    return [tuple(verts[i:i + 3]) for i in range(0, len(verts), 3)]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("stl")
    ap.add_argument("--expect-x", type=float, default=90.0)
    ap.add_argument("--expect-y", type=float, default=62.0)
    ap.add_argument("--expect-z", type=float, default=43.0)
    ap.add_argument("--tol", type=float, default=0.01)
    args = ap.parse_args()

    try:
        tris = read_triangles(args.stl)
    except (OSError, ValueError) as e:
        print(f"NG: {e}")
        return 1

    problems = []

    pts = [p for t in tris for p in t]
    size = [max(p[i] for p in pts) - min(p[i] for p in pts) for i in range(3)]
    for name, got, want in zip("XYZ", size, (args.expect_x, args.expect_y, args.expect_z)):
        if abs(got - want) > args.tol:
            problems.append(f"外寸 {name} が {got:.3f}mm（期待 {want:.3f}mm）")

    edges = Counter()
    for a, b, c in tris:
        for p, q in ((a, b), (b, c), (c, a)):
            edges[(p, q) if p <= q else (q, p)] += 1
    bad = sum(1 for n in edges.values() if n != 2)
    if bad:
        problems.append(f"閉じていない辺が {bad} 本（2枚の面に共有されていない）")

    vol = 0.0
    for (ax, ay, az), (bx, by, bz), (cx, cy, cz) in tris:
        vol += (ax * (by * cz - bz * cy) - ay * (bx * cz - bz * cx) + az * (bx * cy - by * cx)) / 6.0
    if vol <= 0:
        problems.append(f"体積が正でない（{vol:.1f}mm³）")

    print(f"三角形 {len(tris)} 枚 / 外寸 {size[0]:.2f} × {size[1]:.2f} × {size[2]:.2f} mm / 体積 {vol / 1000:.2f} cm³")
    for p in problems:
        print(f"NG: {p}")
    if not problems:
        print("OK")
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main())

# 3w6-stand

[日本語](README.ja.md)

A desk stand for storing a 3W6 split keyboard upright when you are not using it. The two halves go in back to back (keys facing out), pinky side down.

- The weight rests on the base. The case sides below the "shoulders" locate the halves sideways, so the shoulders carry no load.
- The STL for printing and a cardboard test pattern are both generated from one parameter file. You can check the fit with a paper box before you order a print.

Design notes, measurements and the checklist are in [design.md](design.md) (Japanese).

## Status

- 2026-12-10: Checked the fit with the cardboard box (all 4 checks OK). Widened the clearance for the print tolerance and ordered from DMM.make in PA12 (MJF), black.
- 2026-12-16: Arrived. Fits well. The stand slides if you pull the cable on purpose; non-slip pads on the bottom will fix that if it becomes a problem.

## Dimensions (current values)

| Item | Value |
|---|---|
| Overall (base plate) | 90 × 62 × 43 mm |
| Inside | 67.3 wide × 38.4 deep mm (clearance per side: 0.9 wide / 0.7 deep) |
| Side wall height (from inner floor) | Top-edge side 35.5 mm (low wall), bottom-edge side 40.0 mm (high wall) |
| Front/back wall height | 30 mm, with a cut-out window |
| Wall thickness | Walls 2.5 mm, base 3 mm |
| Volume | about 32.2 cm³ |

"Top edge" is the edge away from you when you type (the middle-finger column sticks out 3 mm there). "Bottom edge" is the edge near you, which flares toward the thumb cluster.

## Files

| File | Purpose |
|---|---|
| `params.scad` | Measurements, clearances, wall thickness and derived sizes. Invalid values stop the build with `assert` |
| `stand.scad` | The 3D model |
| `pattern.scad` | Cardboard pattern (floor and four walls, unfolded) |
| `check_stl.py` | Checks the STL's outer size, that it is closed, and its volume (Python 3 standard library only) |
| `build.sh` | Builds the STL, pattern and preview image and runs all checks |
| `out/stand.stl` | STL for printing (ASCII, mm) |
| `out/pattern.pdf` / `out/pattern.svg` | Pattern, actual size on A4 |
| `out/preview.png` | Preview image |

## Building

Requires OpenSCAD (tested with 2026.10.11) and Python 3.

```sh
./build.sh
```

- OpenSCAD is expected at `/Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD`. Otherwise run `OPENSCAD=/path/to/OpenSCAD ./build.sh`.
- It ends with `すべて OK` ("all OK") on success. If you change the outer size from 90 × 62 × 43, also change the expected values in `check_stl.py` (`--expect-x` and so on).

## Fitting your own 3W6

The STL is made from measurements of the author's keyboard (an assembled Beekeeb 3W6 with case). A different case or keycaps changes the sizes, so rebuild it for yours:

1. Put the halves back to back, pinky side down, and measure four sizes:
   - `m_width`: width between the top edge and the bottom edge, at the ring-finger column
   - `m_depth`: thickness of both halves, keycap top to keycap top
   - `m_shoulder_top`: height of the step on the top-edge side (middle-finger column), from the pinky-side end
   - `m_shoulder_bottom`: height of the corner where the bottom edge flares out, from the pinky-side end
2. Enter them in the first four lines of `params.scad` and run `./build.sh`.
3. Print the pattern, build the cardboard box and check that the halves go all the way in, the wall tops do not touch the shoulders, the cable plug clears the walls, and the low/high walls are on the right sides.
4. Look up the dimensional accuracy of the material you will order and set `gap_w` and `gap_d` (see "内寸" in design.md for how they were chosen for MJF PA12).

## Using the pattern

1. Print `out/pattern.pdf` on A4 at 100% (no scaling).
2. Check the "50mm" scale bar with a ruler.
3. Glue it onto thin card (0.2–0.4 mm, like a postcard), cut along the solid lines, fold along the dashed lines and tape the corners. Do not use corrugated cardboard; its thickness makes the inside too narrow.

The labels on the pattern are in Japanese: 上辺側 = top-edge side (low wall), 下辺側 = bottom-edge side (high wall), 前後の壁 = front/back wall, 内底 = inner floor, 高さ = height, 実線で切る・破線で山折りにして壁を立てる = cut the solid lines, mountain-fold the dashed lines to raise the walls, 定規で確かめる = check with a ruler.

## License

[CC BY 4.0](LICENSE)

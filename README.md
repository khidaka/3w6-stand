# 3w6-stand

[日本語](README.ja.md)

A desk stand for storing a [3W6](https://github.com/weteor/3W6) split keyboard upright when you are not using it. The two halves go in back to back (keys facing out), pinky side down.

![The stand holding both halves of a 3W6](docs/stand.jpg)

- The weight rests on the base. The case sides below the "shoulders" locate the halves sideways, so the shoulders carry no load.
- The STL for printing and a cardboard test pattern are both generated from one parameter file. You can check the fit with a paper box before you order a print.

Design notes, measurements and the checklist are in [design.md](design.md) (Japanese).

## Keyboard it was made for

- Beekeeb "Pre-soldered 3W6HS (Hotswappable 3W6) RP2040 36 keys Low Profile Choc Wired Split Keyboard", with case
- Low-profile Choc keycaps bought separately

Other cases or keycaps change the sizes. See [Fitting your own 3W6](#fitting-your-own-3w6).

## Status

- 2026-12-10: Checked the fit with the cardboard box (all 4 checks OK). Widened the clearance for the print tolerance and ordered from DMM.make in PA12 (MJF), black.
- 2026-12-16: Arrived. Fits well, and the stand does not lift when you take the halves out. It slides if you pull the cable on purpose; non-slip pads on the bottom will fix that if it becomes a problem.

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

![Rendered model](out/preview.png)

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

Tested on macOS with OpenSCAD 2026.10.11 and Python 3.

```sh
./build.sh
```

- `build.sh` is a zsh script. OpenSCAD is expected at `/Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD`; otherwise run `OPENSCAD=/path/to/OpenSCAD ./build.sh`.
- The pattern uses the Hiragino Sans font (included with macOS) for its Japanese labels. On other systems, change `font` in `pattern.scad` to a font you have that covers Japanese.
- It ends with `すべて OK` ("all OK") on success. The expected outer size for the STL check comes from `params.scad`, so it follows your changes.

## Fitting your own 3W6

The STL is made from measurements of the keyboard above. A different case or keycaps changes the sizes, so rebuild it for yours:

1. Put the halves back to back, pinky side down, and measure four sizes:
   - `m_width`: width between the top edge and the bottom edge, at the ring-finger column
   - `m_depth`: thickness of both halves, keycap top to keycap top
   - `m_shoulder_top`: height of the step on the top-edge side (middle-finger column), from the pinky-side end
   - `m_shoulder_bottom`: height of the corner where the bottom edge flares out, from the pinky-side end
2. Look up the dimensional accuracy of the material you will order and choose the clearances `gap_w` and `gap_d`. For MJF PA12, this stand uses 0.9 / 0.7 mm so it fits whichever way the part is oriented in the printer (see "内寸" in design.md and the [HP PA 12 datasheet](https://h20195.www2.hp.com/v2/GetDocument.aspx?docname=4AA7-7147ENW)).
3. Enter the four measurements and the two clearances in `params.scad` and run `./build.sh`.
4. Print the pattern, build the cardboard box and check that the halves go all the way in, the wall tops do not touch the shoulders, the cable plug clears the walls, and the low/high walls are on the right sides.
5. If you change any value after this, run `./build.sh` again before you order. If you make the clearances smaller, also build a new cardboard box.
6. Order `out/stand.stl`.

## Using the pattern

1. Print `out/pattern.pdf` on A4 at 100% (no scaling).
2. Check the "50mm" scale bar with a ruler.
3. Glue it onto thin card (0.2–0.4 mm, like a postcard), cut along the solid lines, fold along the dashed lines and tape the corners. Do not use corrugated cardboard; its thickness makes the inside too narrow.

The labels on the pattern are in Japanese: 上辺側 = top-edge side (low wall), 下辺側 = bottom-edge side (high wall), 前後の壁 = front/back wall, 内底 = inner floor, 高さ = height, 実線で切る・破線で山折りにして壁を立てる = cut the solid lines, mountain-fold the dashed lines to raise the walls, 定規で確かめる = check with a ruler.

## License

© 2026 Kenichiro Hidaka

- The scripts `build.sh` and `check_stl.py`: [MIT](LICENSE-MIT)
- Everything else (OpenSCAD models, STL, pattern, images and documents): [CC BY 4.0](LICENSE)

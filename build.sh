#!/bin/zsh
# STL・型紙・確認用の画像を出力し、STL と assert を確かめる。
# SPDX-License-Identifier: MIT
set -uo pipefail
cd "$(dirname "$0")"

OPENSCAD="${OPENSCAD:-/Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD}"
mkdir -p out
fail=0

step() { echo; echo "== $1"; }

step "OpenSCAD のバージョン"
"$OPENSCAD" --version || fail=1

step "STL を出力"
"$OPENSCAD" -o out/stand.stl --export-format asciistl stand.scad 2>&1 | tee out/stand.log
[[ ${pipestatus[1]} -eq 0 ]] || fail=1
if grep -q "WARNING" out/stand.log; then echo "NG: WARNING が出ている"; fail=1; fi

step "STL を確かめる"
# 期待する外寸は stand.scad が echo した値（params.scad から計算）
expect=($(grep -o 'EXPECT [0-9.]* [0-9.]* [0-9.]*' out/stand.log | head -1 | cut -d' ' -f2-))
if [[ ${#expect} -ne 3 ]]; then
    echo "NG: stand.scad の EXPECT 行が見つからない"; fail=1
    expect=(0 0 0)
fi
echo "期待する外寸: ${expect[1]} × ${expect[2]} × ${expect[3]} mm"
python3 check_stl.py out/stand.stl --expect-x ${expect[1]} --expect-y ${expect[2]} --expect-z ${expect[3]} || fail=1

step "確認スクリプトが不合格を出せること（Z の期待値をわざと 7mm ずらす）"
if python3 check_stl.py out/stand.stl --expect-x ${expect[1]} --expect-y ${expect[2]} \
        --expect-z $(( expect[3] + 7 )) >/dev/null; then
    echo "NG: 不合格になるはずが合格した"; fail=1
else
    echo "OK: 不合格になった"
fi

step "成り立たない値で止まること"
for d in "shoulder_relief=0" "gap_w=0" "gap_d=0" "wall=1.5" "chamfer=1"; do
    if "$OPENSCAD" -o out/_assert.stl --export-format asciistl -D "$d" stand.scad >/dev/null 2>&1; then
        echo "NG: $d で止まらなかった"; fail=1
    else
        echo "OK: $d で止まった"
    fi
done
rm -f out/_assert.stl

step "型紙を出力（PDF と SVG）"
"$OPENSCAD" -o out/pattern.pdf pattern.scad 2>&1 | tee out/pattern.log
[[ ${pipestatus[1]} -eq 0 ]] || fail=1
"$OPENSCAD" -o out/pattern.svg pattern.scad >/dev/null 2>&1 || fail=1
if grep -q "WARNING" out/pattern.log; then echo "NG: 型紙で WARNING が出ている"; fail=1; fi

step "確認用の画像"
"$OPENSCAD" -o out/preview.png --imgsize 1200,900 --autocenter --viewall stand.scad >/dev/null 2>&1 \
    || echo "（画像は出せなかった。形の確認は OpenSCAD で stand.scad を開く）"

step "PDF 出力のオプション（参考）"
"$OPENSCAD" --help 2>&1 | grep -i -A1 "pdf" | head -20

echo
if [[ $fail -eq 0 ]]; then echo "すべて OK"; else echo "NG あり"; fi
exit $fail

// 3W6 立て置きスタンド: 厚紙で組む型紙（2D の展開図、原寸）
// 内底を中心に、4枚の壁を外向きに倒した十字形。厚紙の厚みは無視し、内寸どおり。
include <params.scad>

line = 0.3;          // 線の太さ
font = "Hiragino Sans";
ts   = 3.2;          // 文字の大きさ

module cross() {
    square([in_w, in_d], center = true);                                   // 内底
    translate([-in_w / 2 - h_top, -in_d / 2]) square([h_top, in_d]);       // 上辺側の壁
    translate([in_w / 2, -in_d / 2]) square([h_bottom, in_d]);             // 下辺側の壁
    translate([-in_w / 2, in_d / 2]) square([in_w, front_h]);              // 前後の壁
    translate([-in_w / 2, -in_d / 2 - front_h]) square([in_w, front_h]);
}

// 切り線（外周）
module cut_outline() {
    difference() {
        cross();
        offset(delta = -line) cross();
    }
}

// 折り線（破線）
module dashed(len, vertical = false) {
    n = floor(len / 4);
    for (i = [0 : n - 1])
        translate(vertical ? [-line / 2, -len / 2 + i * 4 + 1] : [-len / 2 + i * 4 + 1, -line / 2])
            square(vertical ? [line, 2] : [2, line]);
}

module label(s, size = ts) {
    text(s, size = size, font = font, halign = "center", valign = "center");
}

cut_outline();
translate([-in_w / 2, 0]) dashed(in_d, vertical = true);
translate([in_w / 2, 0]) dashed(in_d, vertical = true);
translate([0, in_d / 2]) dashed(in_w);
translate([0, -in_d / 2]) dashed(in_w);

translate([0, 5]) label(str("内底 ", in_w, " × ", in_d));
translate([0, -3]) label("実線で切る・破線で山折りにして壁を立てる", 2.4);
translate([-in_w / 2 - h_top / 2, 0]) rotate(90) {
    translate([0, 4]) label("上辺側（低い壁）");
    translate([0, -4]) label(str("高さ ", h_top));
}
translate([in_w / 2 + h_bottom / 2, 0]) rotate(-90) {
    translate([0, 4]) label("下辺側（高い壁）");
    translate([0, -4]) label(str("高さ ", h_bottom));
}
translate([0, in_d / 2 + front_h / 2]) label(str("前後の壁 高さ ", front_h));
translate([0, -in_d / 2 - front_h / 2]) label(str("前後の壁 高さ ", front_h));

// 原寸の確認用の目盛り（50mm）
translate([-25, -in_d / 2 - front_h - 12]) {
    square([50, line]);
    translate([0, -2]) square([line, 4 + line]);
    translate([50 - line, -2]) square([line, 4 + line]);
    translate([25, -5]) label("50mm（定規で確かめる）", 2.8);
}

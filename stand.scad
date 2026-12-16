// 3W6 立て置きスタンド: 3Dモデル
// 座標: X=幅方向（−X が上辺側の低い壁、+X が下辺側の高い壁）、Y=厚み方向、Z=上。
// 原点は底板の裏面の中心。内底は Z = base_t。
include <params.scad>

$fn = 48;
eps = 0.01;

module base_plate() {
    linear_extrude(base_t)
        offset(r = base_r)
            square([base_w - 2 * base_r, base_d - 2 * base_r], center = true);
}

// X 側の壁（箱の角を含む）。side = -1: 上辺側、+1: 下辺側
module side_wall(side, h) {
    x0 = side < 0 ? -out_w / 2 : in_w / 2;
    difference() {
        translate([x0, -out_d / 2, base_t - eps]) cube([wall, out_d, h + eps]);
        // 上端の内側の面取り
        translate([side * in_w / 2, 0, base_t + h])
            rotate([90, 0, 0])
                linear_extrude(in_d + 2 * eps, center = true)
                    polygon([[-side * eps, eps], [side * chamfer, eps], [-side * eps, -chamfer]]);
    }
}

// Y 側の壁（X 側の壁のあいだ）。side = -1: 手前、+1: 奥
module front_wall(side) {
    y0 = side < 0 ? -out_d / 2 : in_d / 2;
    difference() {
        translate([-in_w / 2 - eps, y0, base_t - eps]) cube([in_w + 2 * eps, wall, front_h + eps]);
        translate([0, side * in_d / 2, base_t + front_h])
            rotate([90, 0, 90])
                linear_extrude(in_w + 4 * eps, center = true)
                    polygon([[-side * eps, eps], [side * chamfer, eps], [-side * eps, -chamfer]]);
        if (window)
            translate([-window_w / 2, y0 - 1, base_t + window_z0])
                cube([window_w, wall + 2, window_z1 - window_z0]);
    }
}

// build.sh が STL の外寸の期待値として読む
echo(str("EXPECT ", max(base_w, out_w), " ", max(base_d, out_d), " ",
         base_t + max(h_top, h_bottom, front_h)));

union() {
    base_plate();
    side_wall(-1, h_top);
    side_wall(+1, h_bottom);
    front_wall(-1);
    front_wall(+1);
}

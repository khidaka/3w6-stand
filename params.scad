// 3W6 立て置きスタンド: 寸法（単位 mm）
// 実測値が変わったら、下の「実測値」の4項目を直して ./build.sh を実行する。

// ---- 実測値（片付ける向き。高さは小指側の端から） ----
m_width           = 65.5;  // 薬指列側の上辺から下辺まで
m_depth           = 37.0;  // 2枚背中合わせ、キーキャップ上面から上面まで
m_shoulder_top    = 36.5;  // 上辺側の肩（中指列の段）の高さ
m_shoulder_bottom = 41.0;  // 下辺側の肩（斜めに広がる角）の高さ

// ---- 設定 ----
gap_w           = 0.9;   // 片側の隙間（幅）。造形の公差 Z ±1.37（50〜80mm）を見込む
gap_d           = 0.7;   // 片側の隙間（奥行き）。Z ±0.71（30〜50mm）を見込む
shoulder_relief = 1.0;   // 肩と壁の上端のあいだの逃げ
wall            = 2.5;   // 壁の肉厚
base_t          = 3;     // 底板の厚み
base_w          = 90;    // 底板の幅（X）
base_d          = 62;    // 底板の奥行き（Y）
base_r          = 4;     // 底板の角の丸み
front_h         = 30;    // 前後の壁の高さ
chamfer         = 0.5;   // 壁の上端の内側の面取り
window          = true;  // 前後の壁の肉抜き窓
window_w        = 40;
window_z0       = 8;     // 内底からの高さ
window_z1       = 22;

// ---- 導出 ----
in_w     = m_width + 2 * gap_w;               // 内寸の幅
in_d     = m_depth + 2 * gap_d;               // 内寸の奥行き
h_top    = m_shoulder_top - shoulder_relief;      // 上辺側の壁（低い壁）
h_bottom = m_shoulder_bottom - shoulder_relief;   // 下辺側の壁（高い壁）
out_w    = in_w + 2 * wall;
out_d    = in_d + 2 * wall;

// ---- 成り立たない値は止める ----
assert(gap_w > 0 && gap_d > 0, "gap_w・gap_d は 0 より大きくする");
assert(wall >= 2 && base_t >= 2, "肉厚は 2mm 以上にする");
assert(wall - chamfer >= 2, "面取り後の壁の上端が 2mm 未満になる");
assert(h_top < m_shoulder_top && h_bottom < m_shoulder_bottom,
       "壁が肩に届いている（shoulder_relief を 0 より大きくする）");
assert(front_h <= h_top, "前後の壁が上辺側の壁より高い");
assert(base_w >= out_w && base_d >= out_d, "底板が箱より小さい");
assert(!window || (window_z0 >= 2 && front_h - window_z1 >= 2 && in_w - window_w >= 4),
       "窓のまわりの枠が細すぎる");

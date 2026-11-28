// 試し T3: 前面ボタンの盛り上がりの高さ。試作11号の前面の3つのくぼみの上に両面テープで貼って握り比べる。
// 既製品は前面ボタンが盛り上がっていて、その分スイッチを外に出して中の場所を空けている(IMG_1219)。
// 盛り上がるほど中は空くが、指の短い人は届きにくくなる。高さだけを変えた3本。
heights = [2, 4, 6];   // 盛り上がりの高さ(mm)
w = 20.5;              // くぼみと同じ横幅
pitch = 13.5;          // ボタンの間隔(試作11号と同じ)
len_ = 2 * pitch + 11; // 3つのボタンを覆う長さ
r = 1.5;               // 角の丸み
groove = 1;            // ボタンの間の浅い溝(指でボタンの境目が分かるように)
$fn = 32;
module strip(h) difference() {
    hull() for (x = [-len_/2 + r, len_/2 - r], y = [-w/2 + r, w/2 - r]) {
        translate([x, y, 0]) cylinder(r = r, h = 0.01);
        translate([x, y, h - r]) sphere(r = r);
    }
    for (x = [-pitch/2, pitch/2]) translate([x, 0, h + 1.6 - groove]) rotate([90, 0, 0]) cylinder(r = 1.6, h = w + 2, center = true);
    // 裏に高さの数字(テープを貼る面)
    translate([0, 0, -0.01]) linear_extrude(0.6) mirror([1, 0, 0]) text(str(h), size = 7, halign = "center", valign = "center");
}
for (i = [0 : len(heights) - 1]) translate([0, i * (w + 6), 0]) strip(heights[i]);

// A1 mini デュアルスプールハンドル(Terbiu GripNSpool)用のスペーサー。
// 手持ちの木ネジ(太さ約4mm)が長すぎるとき、頭の下にはさんでネジの入る長さを短くする。
// 厚み 1・2・3・4mm を2枚ずつ(左右用)。重ねれば 1〜10mm の好きな厚みにできる。
id = 4.5;          // 穴(ネジが通る。約4mm のネジに少し余裕)
od = 10;           // 外径
thick = [1, 2, 3, 4];
$fn = 48;
for (i = [0 : len(thick) - 1], j = [0, 1])
    translate([i * (od + 4), j * (od + 4), 0])
        difference() {
            cylinder(d = od, h = thick[i]);
            translate([0, 0, -1]) cylinder(d = id, h = thick[i] + 2);
            // 厚みの目印: 縁の切り欠きの数 = 厚み(mm)
            for (k = [0 : thick[i] - 1]) rotate(k * 25) translate([od / 2, 0, -1]) cylinder(d = 1.6, h = thick[i] + 2, $fn = 12);
        }

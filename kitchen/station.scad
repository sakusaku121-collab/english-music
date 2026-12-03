// キッチンステーション(試作2)
// 試作1から: ふたを後ろへ倒して後ろの柱に寄りかからせる(縦置きのスマホに当たらない)。受け皿を 44→80mm に深くしてお玉の頭が入るように
// スマホ(縦・横)・菜箸/お玉の置き場(外して洗える受け皿)・鍋のふた置き・キッチンばさみ立てを1つに。
// A1 mini の台(180mm角)に収まる。素材は PETG(PLA は 60℃前後で柔らかくなる)。
part = "all";        // "base" / "tray" / "all"(並べて表示)

W = 170; D = 168; base_t = 4; R = 8;        // 土台
// スマホの背もたれ
pan_y = 98; pan_t = 5; pan_h = 80; tilt = 20; ledge_z = 18; ledge_d = 12; lip_h = 7; pan_w = 150;
cable_w = 16;                                 // 縦置きで充電ケーブルを通す切り欠き
// 受け皿(別部品)
tray = [140, 80, 14]; tray_wall = 2.4; tray_pos = [5, 5];
// ふた立て
rail_y = 123; rail_d = 22; rail_h = 16; groove_w = 10; groove_d = 11;
// ふたの後ろの柱
post_x0 = 18; post_w = 12; post_t = 7; post_y = 154; post_h = 70;
// はさみ立て
sc = [20, 50, 75]; sc_slot = [12, 34]; sc_pos = [W - 20, 4];

$fn = 40;
module rrect(s, r) linear_extrude(s[2]) offset(r) offset(-r) square([s[0], s[1]]);

module base() {
    difference() {
        union() {
            rrect([W, D, base_t], R);
            // 受け皿を置く場所の縁(ずれ止め)
            translate([tray_pos[0] - 2, tray_pos[1] - 2, 0]) difference() {
                rrect([tray[0] + 4, tray[1] + 4, base_t + 3], 4);
                translate([1.6, 1.6, base_t]) rrect([tray[0] + 0.8, tray[1] + 0.8, 10], 3);
                translate([-1, -5, base_t]) cube([tray[0] + 6, 7, 10]);   // 前は開けて、取り出しやすく
            }
            // スマホの受け(棚)と下の支え
            translate([0, pan_y - ledge_d, 0]) cube([pan_w, ledge_d + pan_t, ledge_z]);
            translate([0, pan_y - ledge_d, 0]) cube([pan_w, 3, ledge_z + lip_h]);   // 前の立ち上がり
            // 背もたれ(後ろへ 20° 倒す)
            translate([0, pan_y, ledge_z - 4]) rotate([-tilt, 0, 0]) cube([pan_w, pan_t, pan_h + 4]);
            // 背もたれの裏の三角の補強
            for (x = [8, pan_w / 2 - 2.5, pan_w - 13]) translate([x, 0, 0]) rotate([90, 0, 90])
                linear_extrude(5) polygon([[pan_y + pan_t - 1, 0], [pan_y + 28, 0], [pan_y + 14, 48], [pan_y + pan_t - 1, ledge_z + 2]]);
            // ふた立て(溝にふたの縁を入れ、後ろへ倒して後ろの柱に寄りかからせる)
            translate([0, rail_y, 0]) rrect([W, rail_d, rail_h], 3);
            // ふたが寄りかかる後ろの柱(2本)。ふたは後ろへ約20°倒れ、高さ約 60mm で柱に当たる
            for (x = [post_x0, W - post_x0 - post_w]) translate([x, post_y, 0]) {
                hull() { cube([post_w, post_t, 1]); translate([post_w / 2, 0, post_h - post_w / 2]) rotate([-90, 0, 0]) cylinder(d = post_w, h = post_t); }
                translate([0, post_t, 0]) rotate([90, 0, 90]) linear_extrude(post_w) polygon([[0, 0], [D - post_y - post_t, 0], [0, 30]]);   // 後ろの支え
            }
            // はさみ立て
            translate([sc_pos[0], sc_pos[1], 0]) rrect(sc, 4);
        }
        // 充電ケーブルの切り欠き(縦置き用、真ん中)
        translate([pan_w / 2 - cable_w / 2, pan_y - ledge_d - 1, ledge_z - 6]) cube([cable_w, ledge_d + 2, 20]);
        // ふたの溝(底は丸く)
        translate([-1, rail_y + rail_d / 2, rail_h - groove_d + groove_w / 2]) rotate([0, 90, 0]) cylinder(d = groove_w, h = W + 2);
        translate([-1, rail_y + rail_d / 2 - groove_w / 2, rail_h - groove_d + groove_w / 2]) cube([W + 2, groove_w, 20]);
        // はさみの穴と水抜き
        translate([sc_pos[0] + (sc[0] - sc_slot[0]) / 2, sc_pos[1] + (sc[1] - sc_slot[1]) / 2, base_t + 2]) rrect([sc_slot[0], sc_slot[1], 100], 3);
        translate([sc_pos[0] + sc[0] / 2, sc_pos[1] + sc[1] / 2, -1]) cylinder(d = 5, h = 10);
    }
}

module tray_part() difference() {
    rrect(tray, 4);
    translate([tray_wall, tray_wall, tray_wall]) rrect([tray[0] - 2 * tray_wall, tray[1] - 2 * tray_wall, 20], 3);
    // 前の縁に3つの V 字の切り欠き(菜箸やお玉の柄を載せる)
    for (x = [tray[0] * 0.2, tray[0] * 0.5, tray[0] * 0.8]) translate([x, -1, tray[2]]) rotate([-90, 0, 0])
        linear_extrude(tray_wall + 2) polygon([[-9, -1], [9, -1], [0, 8]]);
}

if (part == "none") ; else if (part == "base") base();
else if (part == "tray") tray_part();
else { base(); translate([tray_pos[0], tray_pos[1], base_t + 0.5]) color("orange") tray_part(); }

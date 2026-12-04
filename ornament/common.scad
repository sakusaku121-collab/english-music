// =============================================================
// オーナメントの立体の作り方(3つのデザインで共通)
//
// 先に shapes_<名前>.scad(tools/trace_top.py が自動生成)を include してから、これを include する。
// 白1色で刷って、あとから塗る。色ごとに高さを変えて、境目を段差にしている。
//   part = "single"  : 印刷用(白1色)
//   part = "painted" : 塗る色の見本
// =============================================================

base_t    = 3;      // 顔の板の厚み
groove    = 0.6;    // 線の溝の深さ
groove_w  = 0.35;   // 色の塊の中の溝を太らせる量(細すぎると刷れないため)
face_w    = 0.2;    // 顔の板に彫る線を太らせる量

// 盛り上がり(顔の板の上からの高さ)。ふっくらさせるものは丸みの半径も同じにする
bow_rise   = 5;     // リボン
fur_rise   = 4.5;   // 白いひげ・シュシュ
bell_rise  = 3.5;   // ボタン・星
hair_rise  = 3;     // 塗りつぶした髪
line_rise  = 0.8;   // 顔の線・細い髪の毛の線
cheek_rise = 0.8;   // ほっぺ・耳の内側
loop_y     = 55;    // これより上は吊り下げ輪(平たく、丈夫に)。リボンの羽の先(y≈54)まではリボンとして盛る
loop_t     = 4;     // 吊り下げ輪の厚み

c_base = "#F4E3C8"; c_black = "#2A2A2A"; c_red = "#D7262E"; c_brown = "#4A3A36";
c_white = "#FAFAFA"; c_pink = "#F2A0A8"; c_yellow = "#F2C34B";

// 上の縁を半径 r で丸めた押し出し。r を盛り上がりと同じにすると、
// 太いところほど高く、細いところほど低い、ふっくらしたドームになる
module puffy(h, r, steps = 12) {
    linear_extrude(h - r) children();
    for (k = [0 : steps - 1]) {
        z0 = h - r + r * sin(90 * k / steps);
        z1 = h - r + r * sin(90 * (k + 1) / steps);
        translate([0, 0, z0]) linear_extrude(z1 - z0 + 0.01) offset(delta = -r * (1 - cos(90 * (k + 1) / steps))) children();
    }
}

module grooves(top) translate([0, 0, top - groove]) linear_extrude(groove + 1) offset(delta = groove_w) shape_lines();

module upper() intersection() { children(); translate([-200, 0]) square([400, 400]); }   // 顔の中心より上
module lower() intersection() { children(); translate([-200, -400]) square([400, 400]); }

// リボンと吊り下げ輪のつなぎ目(loop_y)で折れないように:
//  - リボンは「少し上まで含めた形」をふっくらさせてから loop_y で切る。切り口の所も低くならない
//  - 吊り下げ輪は loop_overlap だけリボンの中まで下ろして、2つを重ねてつなぐ
//    (面だけで接していると、スライサーが別々の部品として壁を作り、そこで割れる)
loop_overlap = 4;
module bow_shape() intersection() { upper() shape_red(); translate([-200, 0]) square([400, loop_y + 8]); }
module loop_shape() intersection() { shape_red(); translate([-200, loop_y - loop_overlap]) square([400, 400]); }

module bow() difference() {
    union() {
        intersection() {
            puffy(base_t + bow_rise, bow_rise) bow_shape();
            translate([-200, -1, -1]) cube([400, loop_y + 1, 50]);
        }
        puffy(loop_t, 1) loop_shape();
    }
    grooves(base_t + bow_rise);
    translate([0, 0, base_t + bow_rise - 1.2]) linear_extrude(4) offset(delta = -0.2) shape_dark();   // 濃い赤の折り目は一段低く
}

module fur()    difference() { puffy(base_t + fur_rise, fur_rise) shape_white(); grooves(base_t + fur_rise); }
module cheeks() difference() { puffy(base_t + cheek_rise, 0.6) shape_pink(); grooves(base_t + cheek_rise); }
// 小さい星は丸めると消えてしまうので、高さ base_t+bell_rise-1 までは形のまま立ち上げる(髪の上でも見える)
module bell()   difference() { union() { puffy(base_t + bell_rise, bell_rise) shape_yellow(); linear_extrude(base_t + bell_rise - 1) shape_yellow(); } grooves(base_t + bell_rise); }
module hair()   difference() { puffy(base_t + hair_rise, 1.5) shape_brown(); grooves(base_t + hair_rise); }
module hair_lines() linear_extrude(base_t + line_rise) shape_brownline();
module face_lines() linear_extrude(base_t + line_rise) shape_black();
module red_dot() linear_extrude(base_t + 0.6) lower() shape_red();
module disc() difference() {
    linear_extrude(base_t) shape_disc();
    translate([0, 0, base_t - groove]) linear_extrude(groove + 1) offset(delta = face_w) shape_facelines();
}

if (part == "single") {
    union() { disc(); bow(); fur(); cheeks(); bell(); hair(); hair_lines(); face_lines(); red_dot(); }
} else {
    color(c_base) disc();
    color(c_red) { bow(); red_dot(); }
    color(c_white) fur();
    color(c_pink) cheeks();
    color(c_yellow) bell();
    color(c_brown) { hair(); hair_lines(); }
    color(c_black) face_lines();
}

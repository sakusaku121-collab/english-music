// キッチンステーション 試作4(試作3 + お玉を立てる)
// 右の側板を後ろへ高く伸ばし、てっぺんの切り欠きにお玉の柄を掛ける。お玉の頭は受け皿の右側に入れて立てる(市販の「立てるお玉スタンド」と同じ考え方)
// 横から見た1本のなめらかな線(前の縁 → 受け皿のくぼみ → スマホの段 → 背もたれ → ふたの溝)を
// 左右に伸ばした形。右端だけ同じ流れの側板にして、はさみを差す。角はすべて同じ丸み。
part = "all";   // "base" / "tray" / "all"
inW = 152;   cheek = 22;   W = inW + cheek;   D = 147;
tilt = 20;   tn = tan(tilt);
rr = 1.5;                       // 横から見た線の角の丸み(板の厚みの半分より小さく)
plan_r = 10;                    // 上から見た四隅の丸み
fin_y = [125, 141]; fin_h = 40;
mast = [92, 150];                 // お玉を掛ける所(y, 高さ)
$fn = 32;

function front(z) = 66 + (z - 18) * tn;          // 背もたれの前の面
function back(z)  = 71.5 + (z - 18) * tn;        // 背もたれの後ろの面

module round2d() offset(-rr) offset(2 * rr) offset(-rr) children();
profile = [[0,0],[0,24],[12,24],[12,5],[52,5],[52,26],[56,26],[56,18],[66,18],
           [front(100),100],[back(100),100],[back(5),5],
           [fin_y[0],5],[fin_y[0],fin_h],[fin_y[0]+6,fin_h],[fin_y[0]+6,5],
           [fin_y[1],5],[fin_y[1],fin_h],[fin_y[1]+6,fin_h],[fin_y[1]+6,0]];
module side(w) rotate([90, 0, 90]) linear_extrude(w) children();   // 2D(y,z) を x 方向に伸ばす

module body() intersection() {
    union() {
        side(inW) round2d() polygon(profile);
        // 背もたれの裏の支え
        for (x = [8, inW / 2 - 3, inW - 14]) translate([x, 0, 0]) side(6) polygon([[60,0],[110,0],[back(55)+2,55]]);
        // 右の側板(同じ流れの線)
        translate([inW - 1, 0, 0]) side(cheek + 1) round2d() hull() {
            translate([0, 0]) square([1, 1]);
            translate([7, 26]) circle(7);
            translate([back(100) - 5, 95]) circle(6);
            translate([mast[0], mast[1]]) circle(9);          // お玉を掛ける柱のてっぺん
            translate([back(4) + 20, 0]) square([1, 1]);
        }
    }
    // 上から見た四隅を丸める
    translate([0, 0, -1]) linear_extrude(200) offset(plan_r) offset(-plan_r) square([W, D]);
}

module base() difference() {
    body();
    // 前の縁の切り欠き(菜箸・お玉の柄)
    for (x = [inW * 0.2, inW * 0.5, inW * 0.8]) translate([x, -1, 24 + 3]) rotate([-90, 0, 0]) cylinder(d = 18, h = 14);
    // 縦置きスマホの充電ケーブル
    translate([inW / 2 - 8, 51, 14]) cube([16, 6, 40]);
    // はさみの穴(側板に上から)と水抜き
    translate([inW + (cheek - 11) / 2, 50, 55]) cube([11, 32, 200]);          // はさみ(深さ約 70mm、底は浮いている)
    // お玉の柄を掛ける切り欠き(上から U 字)
    translate([inW - 2, mast[0] - 1, mast[1] - 2]) rotate([0, 90, 0]) cylinder(d = 12, h = cheek + 4);
    translate([inW - 2, mast[0] - 7, mast[1] - 2]) cube([cheek + 4, 12, 30]);
    // 受け皿のくぼみと、ふたの溝の水抜き
    for (x = [30, inW - 30]) translate([x, fin_y[0] + 11, -1]) cylinder(d = 5, h = 8);
}
tray = [inW - 6, 38, 8];
module tray_part() difference() {
    translate([0, 0, 0]) linear_extrude(tray[2]) offset(3) offset(-3) square([tray[0], tray[1]]);
    translate([2, 2, 2]) linear_extrude(20) offset(2) offset(-2) square([tray[0] - 4, tray[1] - 4]);
}
if (part == "base") base();
else if (part == "tray") tray_part();
else if (part == "all") { color([0.88, 0.86, 0.81]) base(); color([0.52, 0.64, 0.56]) translate([3, 13, 4.3]) tray_part(); }

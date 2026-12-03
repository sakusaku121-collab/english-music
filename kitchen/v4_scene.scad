O = "land";
$fn = 48;
color([0.80,0.80,0.78]) translate([-80,-110,-5]) cube([340,300,5]);
color([0.90,0.88,0.83]) import("/home/user/english-music/kitchen/stl/kitchen4_base.stl");
color([0.50,0.63,0.55]) translate([3,13,5.3]) import("/home/user/english-music/kitchen/stl/kitchen4_tray.stl");
tn = tan(20);
module phone(w,h) { color([0.12,0.12,0.14]) translate([0,0,0]) cube([w,9,h]); color([0.35,0.55,0.85]) translate([3,-0.5,3]) cube([w-6,0.6,h-6]); }
if (O == "land") translate([3, 57.5, 19]) rotate([-20,0,0]) phone(146,72); else translate([40, 57.5, 19]) rotate([-20,0,0]) phone(72,150);
// ふた(縁を溝に、まっすぐ立てる)
translate([76, 136, 5]) { color("Silver",0.8) translate([0,0,120]) rotate([90,0,0]) cylinder(d=240,h=3,center=true); color("DimGray") translate([0,1.5,120]) rotate([-90,0,0]) cylinder(d=34,h=16); }
// 菜箸・お玉
color("BurlyWood") for (dx=[-2.5,2.5]) hull(){ translate([30.4+dx,30,14]) sphere(2.3); translate([30.4+dx*3,-100,2.5]) sphere(2.5); }
// お玉は受け皿の深さを決めてから描く
// はさみ
color("DarkSlateGray") translate([160, 56, 57]) { cube([6,20,72]); for (dy=[-4,24]) translate([3,dy,80]) rotate([0,90,0]) rotate_extrude() translate([10,0]) circle(3.2); }
// お玉: 頭(直径70mm)は受け皿をまたいで、前の縁と奥の立ち上がりに乗る。口は手前・上向き。
// 柄は頭の奥のふちから出て、右の柱の切り欠きに掛かる
bc = [112, 32, 56]; nk = [163, 92, 146];
rim = bc + [0, 35 * cos(62), 35 * sin(62)];          // 頭の奥のふち(柄の付け根)
color("LightSlateGray") {
  translate(bc) rotate([62, 0, 0]) difference() { sphere(d = 70); sphere(d = 66); translate([-40, -40, 0]) cube(80); }
  hull() { translate(rim) sphere(3.2); translate(nk) sphere(3); }
  hull() { translate(nk) sphere(3); translate(nk + (nk - rim) * 0.3) sphere(3.3); }
}

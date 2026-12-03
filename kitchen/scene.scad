include </home/user/english-music/kitchen/station.scad>
part = "none";
ORIENT = "land";
$fn = 48;
// 調理台
color("Gainsboro") translate([-90, -120, -6]) cube([360, 300, 6]);
color("SteelBlue") base();
color("Orange") translate([tray_pos[0], tray_pos[1], base_t + 0.5]) tray_part();
// スマホ(ケース込み 150x72x9)
color([0.12,0.12,0.14]) if (ORIENT == "land") translate([2, pan_y - 9.5, ledge_z + 1]) rotate([-tilt, 0, 0]) cube([146, 9, 72]);
  else translate([pan_w/2 - 36, pan_y - 9.5, ledge_z + 1]) rotate([-tilt, 0, 0]) cube([72, 9, 150]);
color([0.35,0.6,0.9]) if (ORIENT == "land") translate([6, pan_y - 10, ledge_z + 1]) rotate([-tilt, 0, 0]) translate([0,0,4]) cube([138, 0.6, 64]);
  else translate([pan_w/2 - 32, pan_y - 10, ledge_z + 1]) rotate([-tilt, 0, 0]) translate([0,0,4]) cube([64, 0.6, 142]);
// 充電ケーブル(縦置き)
if (ORIENT == "port") color("White") hull() { translate([pan_w/2, pan_y - 6, ledge_z]) sphere(2); translate([pan_w/2, pan_y - 30, 1]) sphere(2); }
// 鍋のふた 24cm(縁を溝に入れて前へ寄りかかる)
gz = rail_h - groove_d;
translate([W/2, rail_y + rail_d/2, gz]) rotate([-20, 0, 0]) translate([0, 0, 120]) {
  color("Silver", 0.75) rotate([90, 0, 0]) cylinder(d = 240, h = 3, center = true);
  color("DimGray") rotate([90, 0, 0]) translate([0,0,1.5]) cylinder(d = 34, h = 16);
}
// 菜箸(先は受け皿の上、柄は調理台へ)
color("BurlyWood") for (dx = [-2.6, 2.6]) hull() { translate([tray_pos[0] + tray[0]*0.2 + dx, 30, 13]) sphere(2.3); translate([tray_pos[0] + tray[0]*0.2 + dx*3, -110, 6]) sphere(2.6); }
// お玉(柄を真ん中の切り欠きに。頭は直径 75mm)
lx = tray_pos[0] + tray[0]*0.5;
color("LightSlateGray") { hull() { translate([lx, 8, 12]) sphere(3); translate([lx, -110, 6]) sphere(3.5); }
  hull() { translate([lx, 8, 12]) sphere(3); translate([lx, 18, 20]) sphere(3); }
  translate([lx, 18 + 37, 22]) difference() { sphere(d = 75); sphere(d = 71); translate([-50,-50,0]) cube(100); } }
// はさみ
color("DarkSlateGray") translate([sc_pos[0] + 6, sc_pos[1] + 14, base_t + 3]) { cube([6, 22, 70]);
  for (dy = [-6, 28]) translate([3, dy, 78]) rotate([0, 90, 0]) rotate_extrude() translate([11, 0]) circle(3.5); }

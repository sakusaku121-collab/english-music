// 段差ゲージ(01)。木工のセットアップブロックが下敷き。2本組: 2〜10 / 12〜20mm(2mm おき)
// 置いたままの向き(段が上)で刷る。サポート不要。
// 色は高さで分ける(AMS なしで一時停止して入れ替え):
//   z 0〜2.0 黒 / 2.0〜2.6 白(数字と、段の根元の白い線) / 2.6〜3.0 青(「10」の上と青い線) / 3.0〜 黒
part = "both";            // "a"(2〜10) / "b"(12〜20) / "both"
show_color = false;       // true: 色の見本を表示
step_w = 22;              // 1段の長さ
apron_d = 12;             // 手前の数字の帯
tread_d = 22;             // 段の奥行き
apron_h = 2;              // 帯の高さ = いちばん低い段
num_h = 0.6;              // 白い数字の盛り上がり
acc_h = 0.4;              // 青の追加の盛り上がり
ch = 0.8;                 // 上の角の面取り
font = "DejaVu Sans Mono:style=Bold";
L = 5 * step_w;
D = apron_d + tread_d;

module block(x0, x1, y0, y1, h) hull() {
    translate([x0, y0, 0]) cube([x1 - x0, y1 - y0, h - ch]);
    translate([x0 + ch, y0 + ch, 0]) cube([x1 - x0 - 2 * ch, y1 - y0 - 2 * ch, h]);
}
module bar(heights, accent) {
    block(0, L, 0, D, apron_h);
    for (i = [0 : 4]) if (heights[i] > apron_h) block(i * step_w, L, apron_d, D, heights[i]);
    for (i = [0 : 4]) translate([i * step_w + step_w / 2, apron_d / 2, apron_h - 0.01]) {
        linear_extrude(num_h + 0.01) text(str(heights[i]), size = 6, font = font, halign = "center", valign = "center");
        if (heights[i] == accent) linear_extrude(num_h + acc_h + 0.01) text(str(heights[i]), size = 6, font = font, halign = "center", valign = "center");
    }
}
module colored(c, z0, z1) color(c) intersection() { children(); translate([-50, -50, z0]) cube([400, 400, z1 - z0]); }
module show(heights, accent) {
    colored([0.13, 0.14, 0.15], 0, 2.0) bar(heights, accent);
    colored([0.95, 0.95, 0.93], 2.0, 2.6) bar(heights, accent);
    colored([0.24, 0.55, 1.0], 2.6, 3.0) bar(heights, accent);
    colored([0.13, 0.14, 0.15], 3.0, 30) bar(heights, accent);
}
A = [2, 4, 6, 8, 10]; B = [12, 14, 16, 18, 20];
module place() {
    if (part != "b") children(0);
    if (part != "a") translate([0, D + 8, 0]) children(1);
}
if (show_color) place() { show(A, 10); show(B, -1); }
else place() { bar(A, 10); bar(B, -1); }

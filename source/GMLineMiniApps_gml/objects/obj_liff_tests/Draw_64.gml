draw_set_font(-1);
draw_set_colour(fails > 0 ? c_red : c_lime);
draw_text(20, 10, $"GMLineMiniApps autotest: pass={passes} fail={fails}");
draw_set_colour(c_white);
for (var _i = 0; _i < array_length(lines); _i++) draw_text(20, 40 + _i * 19, lines[_i]);

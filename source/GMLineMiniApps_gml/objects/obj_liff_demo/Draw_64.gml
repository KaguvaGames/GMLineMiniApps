draw_set_font(-1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_colour(c_white);
draw_text(20, 20, $"GMLineMiniApps {liff_get_extension_version()} demo   (mock={liff_is_mock()}, initialized={liff_is_initialized()})");
for (var _i = 0; _i < array_length(buttons); _i++)
{
    var _x = 20 + (_i mod 2) * 200, _y = 70 + (_i div 2) * 50;
    draw_set_colour(make_colour_rgb(6, 199, 85));    // LINE green
    draw_rectangle(_x, _y, _x + 190, _y + 42, false);
    draw_set_colour(c_white);
    draw_text(_x + 10, _y + 12, buttons[_i].label);
}
var _ly = 70;
for (var _j = 0; _j < array_length(log_lines); _j++)
{
    draw_text_ext(440, _ly, log_lines[_j], 18, 820);
    _ly += string_height_ext(log_lines[_j], 18, 820) + 4;
    if (_ly > 700) break;
}

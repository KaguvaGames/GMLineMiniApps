if (!mouse_check_button_pressed(mb_left)) exit;
var _mx = device_mouse_x_to_gui(0), _my = device_mouse_y_to_gui(0);
for (var _i = 0; _i < array_length(buttons); _i++)
{
    var _x = 20 + (_i mod 2) * 200, _y = 70 + (_i div 2) * 50;
    if (point_in_rectangle(_mx, _my, _x, _y, _x + 190, _y + 42))
    {
        buttons[_i].action();
        break;
    }
}

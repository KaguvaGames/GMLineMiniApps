// Run the steps one after another
if (end_wait >= 0)
{
    end_wait--;
    if (end_wait == 0)
    {
        var _bad = 0;
        for (var _i = 0; _i < array_length(expected); _i++)
        {
            var _n = calls[$ expected[_i]] ?? 0;
            if (_n != 1) { _bad++; check("callback '" + expected[_i] + "' ran once", false, "ran " + string(_n) + " times"); }
        }
        check($"all {array_length(expected)} callbacks ran exactly once", _bad == 0);
        emit($"LIFFTEST DONE pass={passes} fail={fails}");
        end_wait = -1;
        step = 999999;
    }
    exit;
}
if (step >= array_length(steps)) exit;
if (step >= 0 && waiting > 0 && step_timer < 300) { step_timer++; exit; }
if (wait_sdk && !liff_is_available() && step_timer < 300) { step_timer++; exit; }   // no-mock run: the LIFF SDK is still loading
if (step >= 0 && waiting > 0) { check($"step {step} callbacks arrived", false, $"{waiting} still missing after 5 s"); waiting = 0; }
step++;
step_timer = 0;
if (step < array_length(steps))
{
    emit($"-- step {step}");
    try { method(self, steps[step])(); }
    catch (_e) { check($"step {step} ran", false, string(_e.message)); }
}
else
{
    end_wait = 60;   // a second for late or duplicate callbacks
}

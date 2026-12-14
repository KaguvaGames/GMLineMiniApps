/// GMLineMiniApps demo: one button per LIFF feature, results in the log on the right.
/// Run it as your LIFF app (set the extension option liffId), or locally in mock mode: index.html?liff_mock=1
/// index.html?liff_mock=1&autotest=1 runs the autotest (obj_liff_tests) instead.

log_lines = [];
log_add = function(_text)
{
    array_push(log_lines, _text);
    if (array_length(log_lines) > 30) array_delete(log_lines, 0, 1);
    show_debug_message("[demo] " + _text);
};
log_result = function(_what)
{
    var _me = id;
    var _ctx = { what: _what, owner: _me };
    return method(_ctx, function(_result)
    {
        owner.log_add(what + " -> " + json_stringify(_result));
    });
};
log_code = function(_what, _code)
{
    log_add(_what + " returned " + string(_code) + ((_code == LiffResult.Ok) ? "" : " (" + liff_last_error() + ")"));
};

// (HTML5 passes the URL's query parameters as parameters; "autotest=1" needs the "=")
var _autotest = false;
for (var _i = 0; _i <= parameter_count(); _i++) if (string_pos("autotest=1", string(parameter_string(_i))) > 0) _autotest = true;
if (_autotest)
{
    instance_create_depth(0, 0, 0, obj_liff_tests);
    instance_destroy();
    exit;
}

if (os_browser == browser_not_a_browser)
{
    log_add("GMLineMiniApps works in HTML5 builds only (this target: os_type " + string(os_type) + ").");
}

// Score to share (a game would use its own)
score_demo = irandom_range(100, 9999);
share_link = "";

buttons = [
    { label: "liff_init", action: function() {
        log_code("liff_init", liff_init("", function(_r) {
            log_add("liff_init -> " + json_stringify(_r));
            if (_r.success) log_add("context: " + liff_get_context_json());
        }));
    } },
    { label: "Status", action: function() {
        log_add($"initialized={liff_is_initialized()} mock={liff_is_mock()} in_client={liff_is_in_client()} logged_in={liff_is_logged_in()}");
        log_add($"sdk={liff_get_sdk_version()} os={liff_get_os()} lang={liff_get_app_language()} line={liff_get_line_version()} type={liff_get_context_type()} view={liff_get_view_type()}");
    } },
    { label: "Login", action: function() { log_code("liff_login", liff_login("")); } },
    { label: "Logout", action: function() { log_code("liff_logout", liff_logout()); } },
    { label: "Profile", action: function() { log_code("liff_get_profile", liff_get_profile(log_result("profile"))); } },
    { label: "Friendship", action: function() { log_code("liff_get_friendship", liff_get_friendship(log_result("friendship"))); } },
    { label: "Add friend", action: function() { log_code("liff_request_friendship", liff_request_friendship("gameNotification", log_result("request_friendship"))); } },
    { label: "Tokens", action: function() {
        // Send these to YOUR server and verify them there with LINE (README: Verifying tokens)
        var _a = liff_get_access_token(), _i = liff_get_id_token();
        log_add($"access token: {string_length(_a)} chars, ID token: {string_length(_i)} chars");
        log_add("decoded ID token (display only): " + liff_get_decoded_id_token_json());
    } },
    { label: "Permissions", action: function() {
        liff_permission_query("profile", log_result("permission profile"));
        liff_permission_get_granted_all(log_result("granted"));
    } },
    { label: "Share score", action: function() {
        var _cb = method(self, function(_r) {
            log_add("share -> " + json_stringify(_r));
            if (_r.success && _r.sent) log_add("Thanks for sharing!");
        });
        var _url = (share_link != "") ? share_link : "https://line.me";
        var _msg = liff_message_share_card("GMLineMiniApps demo", $"I scored {score_demo} points!", _url, "Play");
        log_code("liff_share_target_picker", liff_share_target_picker(liff_messages_json([_msg]), true, _cb));
    } },
    { label: "Send to chat", action: function() {
        log_code("liff_send_messages", liff_send_messages(liff_messages_json([liff_message_text($"I scored {score_demo} points!")]), log_result("send_messages")));
    } },
    { label: "Scan QR", action: function() { log_code("liff_scan_code", liff_scan_code(log_result("scan"))); } },
    { label: "Permanent link", action: function() {
        liff_permanent_link_create("", method(self, function(_r) {
            log_add("permanent link -> " + json_stringify(_r));
            if (_r.success) share_link = _r.url;
        }));
    } },
    { label: "Home shortcut", action: function() { log_code("liff_create_shortcut_on_home_screen", liff_create_shortcut_on_home_screen("", log_result("shortcut"))); } },
    { label: "Open LINE site", action: function() { log_code("liff_open_window", liff_open_window("https://developers.line.biz/en/docs/liff/", true)); } },
    { label: "Language ja", action: function() { liff_set_language("ja", log_result("set_language")); } },
    { label: "IAP products", action: function() { liff_iap_get_platform_products(json_stringify(["iap_test_product_id"]), log_result("iap products")); } },
    { label: "Close", action: function() { log_code("liff_close_window", liff_close_window()); } },
];

// Functions written inside a struct literal belong to that struct: bind them to this instance
for (var _b = 0; _b < array_length(buttons); _b++) buttons[_b].action = method(self, buttons[_b].action);

// Start at once: a LIFF app must run liff.init on every page load
buttons[0].action();

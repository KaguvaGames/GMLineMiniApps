/// GMLineMiniApps autotest: index.html?liff_mock=1&autotest=1 (HTML5, mock mode).
/// Every line goes to the browser console: "LIFFTEST PASS <name>", "LIFFTEST FAIL <name>: <why>", and at the end
/// "LIFFTEST DONE pass=<n> fail=<n>". Steps run one after another; a step waits until all its callbacks came back
/// (or 5 s). At the end every callback must have run exactly once.

passes = 0;
fails = 0;
lines = [];
calls = {};        // callback name -> how many times it ran
expected = [];     // callback names that must run exactly once
waiting = 0;       // callbacks the current step still waits for
step = -1;
step_timer = 0;
end_wait = -1;
wait_sdk = false;  // the no-mock run waits for the SDK before each step

emit = function(_text)
{
    show_debug_message(_text);
    array_push(lines, _text);
    if (array_length(lines) > 34) array_delete(lines, 0, 1);
};
check = function(_name, _ok, _why = "")
{
    if (_ok) { passes++; emit("LIFFTEST PASS " + _name); }
    else { fails++; emit("LIFFTEST FAIL " + _name + (_why != "" ? ": " + _why : "")); }
};
eq = function(_name, _got, _want)
{
    check(_name, _got == _want, "got " + string(_got) + ", want " + string(_want));
};
// A callback that counts its runs, then runs _then(result)
cb = function(_name, _then = undefined)
{
    array_push(expected, _name);
    waiting++;
    var _me = id;
    var _ctx = { owner: _me, name: _name, then_fn: _then };
    return method(_ctx, function(_result)
    {
        var _o = owner;
        _o.calls[$ name] = (_o.calls[$ name] ?? 0) + 1;
        _o.waiting--;
        if (!is_struct(_result)) { _o.check(name + " result is a struct", false, typeof(_result)); return; }
        if (then_fn != undefined) then_fn(_result);
    });
};
// Expects a failed result with this error code
expect_fail = function(_name, _code)
{
    var _me = id;
    var _ctx = { owner: _me, name: _name, code: _code };
    return cb(_name, method(_ctx, function(_r)
    {
        owner.check(name + " fails", !_r.success, json_stringify(_r));
        owner.eq(name + " error_code", _r.error_code, code);
        owner.check(name + " has a message", string_length(_r.error_message) > 0);
    }));
};
mock = function(_data) { return liff_mock_set(json_stringify(_data)); };
// Makes a LIFF API fail in mock mode (_code "" clears it): liff_mock_set's "$errors" key
mock_error = function(_api, _code, _message = "")
{
    var _errors = {};
    _errors[$ _api] = (_code == "") ? undefined : { code: _code, message: _message };
    var _data = {};
    _data[$ "$errors"] = _errors;
    return liff_mock_set(json_stringify(_data));
};

steps = [
    // ---- before liff_init
    function() {
        eq("extension version", liff_get_extension_version(), "1.0.0");
        check("not initialized yet", !liff_is_initialized());
        eq("is_logged_in before init", liff_is_logged_in(), false);
        eq("context before init", liff_get_context_json(), "");
        eq("profile before init returns NotInitialized", liff_get_profile(expect_fail("profile before init", "NOT_INITIALIZED")), LiffResult.NotInitialized);
        eq("open_window before init", liff_open_window("https://line.me", false), LiffResult.NotInitialized);
        eq("mock_set before the SDK", liff_mock_set("{}"), LiffResult.Unsupported);
    },
    // ---- init (mock)
    function() {
        eq("liff_init returns Ok", liff_init("", cb("init", function(_r) {
            check("init success", _r.success, json_stringify(_r));
            eq("init mock flag", _r.mock, true);
            eq("init is_logged_in", _r.is_logged_in, false);
            eq("init os", _r.os, "web");
            check("init is_in_client is a bool", is_bool(_r.is_in_client));
        })), LiffResult.Ok);
        eq("second liff_init while running is Busy", liff_init("", expect_fail("init twice", "BUSY")), LiffResult.Busy);
    },
    function() {
        check("initialized", liff_is_initialized());
        check("available", liff_is_available());
        check("mock", liff_is_mock());
        eq("liff_init after init", liff_init("", expect_fail("init again", "ALREADY_INITIALIZED")), LiffResult.AlreadyInitialized);
        check("sdk version", liff_get_sdk_version() != "", liff_get_sdk_version());
        eq("os", liff_get_os(), "web");
        eq("app language", liff_get_app_language(), "en");
        eq("line version (external)", liff_get_line_version(), "");
        eq("in client", liff_is_in_client(), false);
        eq("context type", liff_get_context_type(), "group");
        eq("view type", liff_get_view_type(), "full");
        var _ctx = json_parse(liff_get_context_json());
        check("context json scope", is_array(_ctx[$ "scope"]) && array_length(_ctx[$ "scope"]) == 3);
        eq("access token", liff_get_access_token(), "access_token");
        eq("id token", liff_get_id_token(), "id_token");
        eq("decoded id token", liff_get_decoded_id_token_json(), "{}");
        eq("api available (mock default)", liff_is_api_available("shareTargetPicker"), false);
        eq("profile when logged out", liff_get_profile(expect_fail("profile logged out", "NOT_LOGGED_IN")), LiffResult.NotLoggedIn);
    },
    // ---- login and profile
    function() {
        eq("liff_login", liff_login(""), LiffResult.Ok);
        eq("mock_set logged in", mock({ isLoggedIn: true }), LiffResult.Ok);
        eq("mock_set bad json", liff_mock_set("[1,2]"), LiffResult.InvalidArgument);
        check("logged in", liff_is_logged_in());
        liff_get_profile(cb("profile default", function(_r) {
            check("profile success", _r.success, json_stringify(_r));
            eq("profile user_id", _r.user_id, "123456789");
            eq("profile display_name", _r.display_name, "Brown");
            eq("profile status_message", _r.status_message, "hello");
            eq("profile picture_url (none)", _r.picture_url, "");
        }));
    },
    function() {
        mock({ getProfile: { userId: "U4af4980629", displayName: "コニー 🐰", pictureUrl: "https://profile.line-scdn.net/x" } });
        liff_get_profile(cb("profile unicode", function(_r) {
            eq("profile unicode name", _r.display_name, "コニー 🐰");
            eq("profile picture", _r.picture_url, "https://profile.line-scdn.net/x");
            eq("profile no status", _r.status_message, "");
        }));
        liff_get_friendship(cb("friendship default", function(_r) { eq("friend_flag false", _r.friend_flag, false); }));
    },
    function() {
        mock({ getFriendship: { friendFlag: true } });
        liff_get_friendship(cb("friendship true", function(_r) { eq("friend_flag true", _r.friend_flag, true); }));
        liff_request_friendship("gameNotification", cb("request friendship", function(_r) { check("request friendship success", _r.success, json_stringify(_r)); }));
    },
    // ---- permissions
    function() {
        liff_permission_query("profile", cb("permission query", function(_r) { eq("permission state", _r.state, "unavailable"); }));
        eq("permission query empty", liff_permission_query("", expect_fail("permission empty", "INVALID_ARGUMENT")), LiffResult.InvalidArgument);
        liff_permission_get_granted_all(cb("granted all", function(_r) {
            check("scopes array", is_array(_r.scopes) && array_length(_r.scopes) == 2, json_stringify(_r));
            if (is_array(_r.scopes) && array_length(_r.scopes) == 2) eq("scope 0", _r.scopes[0], "openid");
        }));
        liff_permission_request_all(cb("request all", function(_r) { check("request all success", _r.success); }));
    },
    // ---- share target picker
    function() {
        var _msgs = liff_messages_json([liff_message_text("I scored 1200!")]);
        eq("picker when API unavailable", liff_share_target_picker(_msgs, true, expect_fail("picker unavailable", "UNSUPPORTED")), LiffResult.Unsupported);
        mock({ isApiAvailable: true });
        eq("picker bad json", liff_share_target_picker("not json", true, expect_fail("picker bad json", "INVALID_ARGUMENT")), LiffResult.InvalidArgument);
        eq("picker 6 messages", liff_share_target_picker(liff_messages_json(array_create(6, liff_message_text("x"))), true, expect_fail("picker 6", "INVALID_ARGUMENT")), LiffResult.InvalidArgument);
        eq("picker cancelled returns Ok", liff_share_target_picker(_msgs, true, cb("picker cancel", function(_r) {
            check("picker cancel success", _r.success, json_stringify(_r));
            eq("picker cancel sent", _r.sent, false);
        })), LiffResult.Ok);
        eq("second picker is Busy", liff_share_target_picker(_msgs, false, expect_fail("picker busy", "BUSY")), LiffResult.Busy);
    },
    function() {
        mock({ shareTargetPicker: { status: "success" } });
        var _card = liff_message_share_card("Demo", "I scored 1200!", "https://liff.line.me/123-abc", "Play", "https://example.com/i.png");
        liff_share_target_picker(liff_messages_json([_card, liff_message_image("https://example.com/i.png")]), true, cb("picker sent", function(_r) {
            eq("picker sent", _r.sent, true);
        }));
    },
    function() {
        mock_error("shareTargetPicker", "FORBIDDEN", "shareTargetPicker is disabled in the console");
        liff_share_target_picker(liff_messages_json([liff_message_text("x")]), true, expect_fail("picker forbidden", "FORBIDDEN"));
    },
    function() {
        mock_error("shareTargetPicker", "");
        liff_share_target_picker(liff_messages_json([liff_message_text("x")]), true, cb("picker after error cleared", function(_r) { eq("picker works again", _r.sent, true); }));
    },
    // ---- send messages
    function() {
        eq("send outside LINE", liff_send_messages(liff_messages_json([liff_message_text("hi")]), expect_fail("send external", "UNSUPPORTED")), LiffResult.Unsupported);
        mock({ isInClient: true });
        check("in client now", liff_is_in_client());
        liff_send_messages(liff_messages_json([liff_message_text("hi")]), cb("send", function(_r) { check("send success", _r.success, json_stringify(_r)); }));
        eq("send empty array", liff_send_messages("[]", expect_fail("send empty", "INVALID_ARGUMENT")), LiffResult.InvalidArgument);
    },
    function() {
        mock_error("sendMessages", "403", "chat_message.write scope missing");
        liff_send_messages(liff_messages_json([liff_message_text("hi")]), expect_fail("send forbidden", "403"));
    },
    // ---- scan, links, windows, language, shortcut
    function() {
        liff_scan_code(cb("scan default", function(_r) { eq("scan value", _r.value, "https://line.me"); }));
        eq("second scan is Busy", liff_scan_code(expect_fail("scan busy", "BUSY")), LiffResult.Busy);
        liff_permanent_link_create("", cb("permanent link", function(_r) { eq("permanent link url", _r.url, "https://line.me"); }));
        eq("open window relative url", liff_open_window("index.html", false), LiffResult.InvalidArgument);
        eq("open window", liff_open_window("https://developers.line.biz/", true), LiffResult.Ok);
        liff_set_language("ja", cb("set language", function(_r) { check("set language success", _r.success); }));
        eq("set language empty", liff_set_language("", expect_fail("language empty", "INVALID_ARGUMENT")), LiffResult.InvalidArgument);
        liff_create_shortcut_on_home_screen("", cb("shortcut", function(_r) { check("shortcut success", _r.success, json_stringify(_r)); }));
    },
    function() {
        mock({ scanCode: { value: "GM-QR-42" } });
        liff_scan_code(cb("scan custom", function(_r) { eq("scan custom value", _r.value, "GM-QR-42"); }));
    },
    // ---- in-app purchase
    function() {
        eq("products bad json", liff_iap_get_platform_products("iap_test_product_id", expect_fail("products bad", "INVALID_ARGUMENT")), LiffResult.InvalidArgument);
        liff_iap_get_platform_products(json_stringify(["iap_test_product_id"]), cb("products", function(_r) {
            var _p = _r.products[$ "iap_test_product_id"];
            check("product found", is_struct(_p), json_stringify(_r));
            if (is_struct(_p))
            {
                eq("product price", _p[$ "price"], 150);
                eq("product currency", _p[$ "currency"], "yen");
                eq("product name", _p[$ "productName"], "IAP test product");
            }
        }));
        liff_iap_request_consent_agreement(cb("iap consent", function(_r) { check("consent success", _r.success); }));
    },
    function() {
        eq("payment without order id", liff_iap_create_payment("iap_test_product_id", "", expect_fail("payment no order", "INVALID_ARGUMENT")), LiffResult.InvalidArgument);
        liff_iap_create_payment("iap_test_product_id", "order-0001", cb("payment", function(_r) { check("payment success", _r.success, json_stringify(_r)); }));
    },
    function() {
        mock_error("iap.createPayment", "CANCELED", "Transaction was canceled.");
        liff_iap_create_payment("iap_test_product_id", "order-0002", expect_fail("payment cancel", "CANCELED"));
    },
    // ---- many callbacks in one frame (handles and the packet queue)
    function() {
        var _me = id;
        for (var _i = 0; _i < 40; _i++)
        {
            liff_get_friendship(cb("burst " + string(_i), method({ owner: _me, i: _i }, function(_r) {
                if (!_r.success || !_r.friend_flag) owner.check("burst " + string(i), false, json_stringify(_r));
            })));
        }
    },
    // ---- clear, logout, close
    function() {
        eq("mock clear", liff_mock_clear(), LiffResult.Ok);
        eq("logged out after clear", liff_is_logged_in(), false);
        eq("profile after clear", liff_get_profile(expect_fail("profile after clear", "NOT_LOGGED_IN")), LiffResult.NotLoggedIn);
        mock({ isLoggedIn: true });
        liff_iap_create_payment("iap_test_product_id", "order-0003", cb("payment after clear", function(_r) { check("errors cleared by mock_clear", _r.success, json_stringify(_r)); }));
        eq("logout", liff_logout(), LiffResult.Ok);
        eq("close window", liff_close_window(), LiffResult.Ok);
    },
];

// Without the mock (index.html?autotest=1, no liff_mock=1, no liffId option): only the refusals can be tested
var _mock_url = false;
for (var _i = 0; _i <= parameter_count(); _i++) if (string_pos("liff_mock=1", string(parameter_string(_i))) > 0) _mock_url = true;
if (!_mock_url)
{
    emit("no liff_mock=1 in the URL: testing the no-LIFF-ID path only");
    wait_sdk = true;
    steps = [
        function() {
            eq("init without LIFF ID", liff_init("", expect_fail("init no id", "INVALID_ARGUMENT")), LiffResult.InvalidArgument);
            check("still not initialized", !liff_is_initialized());
            eq("mock_set outside mock mode", liff_mock_set("{}"), LiffResult.Unsupported);
            eq("not mock", liff_is_mock(), false);
            eq("profile without init", liff_get_profile(expect_fail("profile no init", "NOT_INITIALIZED")), LiffResult.NotInitialized);
        },
        function() {
            // the SDK loads at game start (option loadSdkAtStart): give it up to 5 s
            check("SDK loaded from LINE's CDN", liff_is_available(), liff_last_error());
            eq("sdk version", liff_get_sdk_version(), "2.32.1");
            eq("os before init", liff_get_os(), "web");
            eq("not in client", liff_is_in_client(), false);
        },
    ];
}


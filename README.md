# GMLineMiniApps

LINE MINI App / LIFF support for GameMaker **HTML5** games: one GML API (`liff_*`) over LINE's LIFF SDK, made with
extgen (spec in [`spec.gmidl`](source/GMLineMiniApps_gml/extensions/GMLineMiniApps/source/spec.gmidl)), callbacks
through extgen's ExtensionCore.

- LIFF SDK **2.32.1**, loaded from LINE's CDN (pinned; never use 2.20.0 - 2.31.0, which LINE blocked for
  CVE-2026-112148). The SDK is not bundled: its licence is the LINE Developers Agreement.
- Mock mode with LINE's own [`@line/liff-mock`](https://github.com/line/liff-mock) 1.1.0 (Apache-2.0): the whole API
  works on a desktop browser with no LINE account.
- What LINE MINI Apps require (regions, accounts, review, ads, payments): [docs/RESEARCH.md](docs/RESEARCH.md).

## When to use it

**A good choice for:**

- Web games opened inside the LINE app, with login, profile, friend invitations and shared score cards.
- Trying every feature on a desktop browser first, with LINE's own test mode and no LINE account.

**Better with something else:**

- Players outside Japan, Taiwan and Thailand: LINE Mini Apps exist only there, so a normal web export reaches more people.
- Selling items as a small team: LINE allows purchases only in verified Mini Apps of companies in Japan.
- Anyone who needs a proven path: nothing after the login was tried yet, and never inside the real LINE app.

## Status (2026-12-09)

| What | State |
|---|---|
| HTML5 against the LIFF mock (real SDK 2.32.1 + `@line/liff-mock`), headless Edge | **145/145 pass** |
| HTML5 without the mock (SDK loads from LINE's CDN; no LIFF ID; mock refused) | **16/16 pass** |
| Demo room (buttons for every feature), mock mode | runs; clicked init, login, permissions, link, shortcut |
| HTML5 on a real https site with a real LIFF ID (2026-12-13, headless Edge, not logged in) | passes by hand check: LINE's link opens the game, `liff_init` succeeds, status and context are real, `liff_login` opens LINE's login page. Nothing after the login was tried |
| Inside the real LINE app with a real LIFF ID | **not tested**: needs your LINE Developers channel (below) |
| In-app purchase for real | **not tested**: verified Japanese MINI App only |
| Other targets (Windows, macOS, mobile native) | not supported, not tested. Guard calls with `os_browser != browser_not_a_browser` |

The autotest covers every function: results and error codes, the LiffResult of each call, Unicode in callback
strings, nested structs/arrays in results, `Busy` for a second picker/scan, LIFF errors passed through
(`FORBIDDEN`, `403`, `CANCELED`), 40 callbacks in one frame, and that every callback ran **exactly once**.

## Use it in a game

1. Copy into your project: the extensions `GMLineMiniApps` and `ExtensionCore`, the scripts `GMLineMiniApps_API`,
   `GMLineMiniApps_web`, `GMLineMiniApps_helpers`, `ExtensionCore_api`, `ExtensionCore_exports`.
2. Extension options (double-click the extension):
   - `liffId`: your LIFF ID (`1234567890-AbCdEfGh`) from the LINE Developers console. Never commit someone else's.
   - `mockMode`: `url` (default: `?liff_mock=1` turns the mock on; ignored inside the real LINE app), `off` for
     release builds, `always` only for local tests.
   - `withLoginOnExternalBrowser`, `loadSdkAtStart` (default on), `sdkUrl`, `mockUrl`.
3. In your first room:

```gml
liff_init("", function(_r) {            // "" = the liffId option
    if (!_r.success) { show_debug_message("LIFF: " + _r.error_code + " " + _r.error_message); exit; }
    if (!liff_is_logged_in()) liff_login("");   // only outside the LINE app; the page reloads logged in
    liff_get_profile(function(_p) {
        if (_p.success) global.player_name = _p.display_name;
    });
});
```

Share a score with friends (the user picks the chats):

```gml
liff_permanent_link_create("", function(_l) {
    var _card = liff_message_share_card("My Game", "I scored 1200!", _l.url, "Play");
    liff_share_target_picker(liff_messages_json([_card]), true, function(_r) {
        if (_r.success && _r.sent) reward_for_sharing();   // _r.sent = false: the user closed the picker
    });
});
```

### The rules every call follows

- Async functions take `callback(result)` and call it **exactly once**, the frame after LIFF answers. `result` always
  has `success`, `error_code` (`""`, a LIFF code such as `FORBIDDEN` / `INVALID_ARGUMENT` / `403` / `CANCELED`, or
  the extension's `NOT_INITIALIZED`, `BUSY`, `NOT_LOGGED_IN`, `UNSUPPORTED`, `EXCEPTION`, `ALREADY_INITIALIZED`) and
  `error_message`, plus the fields listed below. On failure those fields are still there (empty).
- Every function also returns a `LiffResult` at once (`Ok`, `NotInitialized`, `AlreadyInitialized`,
  `InvalidArgument`, `Unsupported`, `Busy`, `NotLoggedIn`, `InternalError`); `liff_last_error()` gives the reason.
- Order of checks: not initialized, bad arguments, not logged in, not available here, busy.

### Functions

| Function | Result fields / returns |
|---|---|
| `liff_init(liff_id, cb)` | `is_in_client`, `is_logged_in`, `os`, `mock` |
| `liff_is_initialized()`, `liff_is_available()`, `liff_is_mock()` | bool |
| `liff_last_error()`, `liff_get_extension_version()`, `liff_get_sdk_version()` | string |
| `liff_get_os()` (`ios`/`android`/`web`), `liff_get_app_language()`, `liff_get_line_version()` | string |
| `liff_is_in_client()`, `liff_is_logged_in()`, `liff_is_api_available(name)` | bool |
| `liff_get_context_json()`, `liff_get_context_type()`, `liff_get_view_type()` | string (JSON / `utou` `group` `room` `external` `none` / `compact` `tall` `full`) |
| `liff_login(redirect_uri)`, `liff_logout()` | LiffResult (login navigates away outside LINE) |
| `liff_get_access_token()`, `liff_get_id_token()`, `liff_get_decoded_id_token_json()` | string (see *Tokens*) |
| `liff_get_profile(cb)` | `user_id`, `display_name`, `picture_url`, `status_message` |
| `liff_get_friendship(cb)` | `friend_flag` |
| `liff_request_friendship(template_id, cb)` | `""` or `gameInfoTips`, `gameNotification`, `bonusItem`, `eventReward` |
| `liff_permission_query(permission, cb)` | `state`: `granted` / `prompt` / `unavailable` |
| `liff_permission_get_granted_all(cb)` | `scopes` (array) |
| `liff_permission_request_all(cb)` | (MINI App with channel consent simplification) |
| `liff_share_target_picker(messages_json, is_multiple, cb)` | `sent` (false = closed by the user) |
| `liff_send_messages(messages_json, cb)` | (LIFF browser opened from a chat, `chat_message.write`) |
| `liff_scan_code(cb)` | `value` (liff.scanCodeV2) |
| `liff_open_window(url, external)`, `liff_close_window()` | LiffResult |
| `liff_permanent_link_create(url, cb)` | `url` (`https://liff.line.me/...`; `""` = this page) |
| `liff_create_shortcut_on_home_screen(url, cb)` | (verified MINI Apps; call right after a tap) |
| `liff_set_language(language, cb)` | (LIFF's own screens) |
| `liff_iap_request_consent_agreement(cb)` | |
| `liff_iap_get_platform_products(product_ids_json, cb)` | `products`: `{ id: { currency, price, productName } }` |
| `liff_iap_create_payment(product_id, order_id, cb)` | cancel = `CANCELED` |
| `liff_mock_set(data_json)`, `liff_mock_clear()` | mock mode only |

Message helpers (`GMLineMiniApps_helpers`): `liff_message_text`, `liff_message_image`, `liff_message_flex`,
`liff_message_share_card`, `liff_messages_json([...])`. At most 5 messages per call.

### Tokens: verify them on your server

A game must never send a user id or profile to its server as proof. Send the **token** and let the server ask LINE:

- Access token (`liff_get_access_token()`, 12 h):
  `GET https://api.line.me/oauth2/v2.1/verify?access_token=<token>` -> check `client_id` == your channel ID and
  `expires_in > 0`; then `GET https://api.line.me/v2/profile` with `Authorization: Bearer <token>` for the user id.
- ID token (`liff_get_id_token()`, 1 h, `openid` scope): `POST https://api.line.me/oauth2/v2.1/verify` with form
  fields `id_token` and `client_id` -> `sub` is the user id.
- In-app purchase: your server verifies the access token, reserves the purchase with LINE (gets `orderId`), the game
  calls `liff_iap_create_payment`, and the server grants the item **only** from LINE's purchase-complete webhook.

`liff_get_decoded_id_token_json()` and `liff_get_profile()` are for showing names and pictures only.

### Mock mode (no LINE needed)

Open the build with `index.html?liff_mock=1` (or set `mockMode` to `always`). LINE's `@line/liff-mock` answers
everything: user "Brown", context type `group`, not logged in. Change answers from GML:

```gml
liff_mock_set(json_stringify({ isLoggedIn: true, isInClient: true, isApiAvailable: true,
                               getProfile: { userId: "U1", displayName: "Cony" } }));
// make a call fail, as LIFF would ("$errors" is this extension's addition; null clears it):
var _e = {}; _e[$ "shareTargetPicker"] = { code: "FORBIDDEN", message: "disabled in the console" };
var _d = {}; _d[$ "$errors"] = _e;
liff_mock_set(json_stringify(_d));
liff_mock_clear();   // back to the defaults
```

The mock's keys are LIFF's API names (`getProfile`, `getFriendship`, `shareTargetPicker`, `scanCode`,
`permission.getGrantedAll`, `iap.getPlatformProducts`...): see liff-mock's README. The mock plugin loads from
unpkg.com (pinned, with a subresource-integrity hash), only in mock mode.

## Host a GameMaker HTML5 build as a LIFF app / LINE MINI App

You need the accounts and channel from [docs/RESEARCH.md](docs/RESEARCH.md#what-you-the-user-need-and-what-you-must-do-yourself);
creating them, accepting LINE's agreements and the MINI App review are yours to do.

1. **Project options (HTML5):** WebGL *Required* (`option_html5_webgl: 1`, as in the demo); scale to fit; for a MINI
   App keep the top-right **action button** area free (it cannot be hidden) and test landscape safe areas.
2. **Extension options:** `liffId` = your LIFF ID; `mockMode` = `off` for the build you publish.
3. **Build** HTML5 (IDE: *Create Executable* -> zip; or Igor `-- HTML5 zip`) and unzip it.
4. **Upload** the folder to an **HTTPS** host, e.g. `https://example.com/mygame/` (index.html at that path;
   `html5game/` beside it). No `#` in the URL.
5. **LINE Developers console** -> your channel -> LIFF (or the MINI App channel's settings):
   - Endpoint URL: `https://example.com/mygame/index.html`
   - Size: Full (MINI Apps are always Full)
   - Scopes: `openid`, `profile` (+ `chat_message.write` for `liff_send_messages`)
   - Switch on **shareTargetPicker** and **Scan QR** if you use them; link a LINE Official Account for friendship.
6. **Open it in LINE:** send yourself `https://liff.line.me/<LIFF ID>` in a LINE chat and tap it (or use
   `liff_permanent_link_create` links). Outside LINE the same link opens the external-browser flow (LINE Login).
7. **Performance:** MINI App review asks for Lighthouse Performance >= 50. Keep the build small (one texture page,
   music after start, no built-in font) as in the web-game rules.
8. **Phone tests against your PC:** `@line/liff-cli`'s `serve` gives a local HTTPS URL to use as the endpoint while
   developing; `@line/liff-inspector` gives DevTools for the page inside LINE.

## Build and test this repo

- Regenerate the GML wrappers after editing `spec.gmidl` (extgen runs on the Mac mini, `~/tools/extgen/extgen
  --config config.json`), then:
  1. `perl tools/patch_extcore_web.pl source/GMLineMiniApps_gml/scripts/ExtensionCore_api/ExtensionCore_api.gml`
  2. `python tools/patch_ext_yy.py source/GMLineMiniApps_gml/extensions/GMLineMiniApps/GMLineMiniApps.yy`
  3. Add the new function to `GMLineMiniApps.js` (`api.<name>` and the `gmliff_js_<name>` line at the end).
- Autotest: `bash tools/web/build_and_test.sh <work folder> [port]` (Igor HTML5 zip from a copy of the project,
  local server, headless Edge; needs the internet for LINE's CDN and unpkg). It prints the `LIFFTEST` summary of both
  runs and exits 0 only when both have `fail=0`.

### extgen on HTML5 (why the extra scripts exist)

extgen has no web target. `GMLineMiniApps.js` implements the generated `__EXT_NATIVE__*` functions in extgen's wire
format, and three extgen bugs in the web runner are worked around (shared with GMRtMidi, GMSensors, GMGameAnalytics;
details in `D:/Github/GMRtMidi/docs/EXTGEN_BUGS.md`):

1. Every callback got handle 0 and the web `ds_map` mixed int64 keys: `tools/patch_extcore_web.pl` (re-run after
   every extgen run).
2. The dispatcher got `undefined` for its handler: `scripts/GMLineMiniApps_web`.
3. Strings in callback results read `""` (buffer used size): also `scripts/GMLineMiniApps_web`; the JS never asks GML
   to grow its buffer mid-frame (packets wait for the next frame instead).

Callback results use ExtensionCore's generic struct/array values, so nested LIFF data (IAP products, scopes) arrives
as real GML structs and arrays.

## Support

GMLineMiniApps is free, also in games that you sell (see the licence). If it helps your game, you can support Kaguva Games
on Ko-fi: https://ko-fi.com/kaguva. Tips pay for new extensions and test devices. They are never required.

## Licence

GMLineMiniApps: free to use, also in games you sell. Your game's credits must say "Uses GMLineMiniApps by Kaguva Games". See [LICENSE](LICENSE).

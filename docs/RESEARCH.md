# LIFF and LINE MINI App: what a GameMaker game needs (research, 2026-12-09)

Read from the official LINE Developers pages on 2026-12-09 (links at each point) and from the npm packages
`@line/liff` 2.32.1 and `@line/liff-mock` 1.1.0. Things that could not be confirmed are marked **unconfirmed**.

## In one paragraph

A LINE MINI App is a web page (here: a GameMaker HTML5 build on your own HTTPS host) that LINE opens inside its app
through LIFF, LINE's JavaScript SDK. GMLineMiniApps wraps LIFF for GML. You can make a plain **LIFF app** today
(any LINE Developers account, a LINE Login channel), but LINE now recommends a **LINE MINI App channel** for new apps.
MINI Apps exist only for **Japan, Taiwan and Thailand**, and a *verified* MINI App (the one users can find, with the
badge, home-screen shortcut, service messages and in-app purchase) can only be published by a **company** (or a
Japanese sole proprietor), after a review of about 1-2 weeks. Ads are limited to LY Ads Network in Japan, paid items
must use LINE's in-app purchase (Japan only), and gambling-like content is forbidden.

## The SDK

- Latest LIFF SDK: **2.32.1** (2026-12-08). CDN: `https://static.line-scdn.net/liff/edge/versions/2.32.1/sdk.js`
  (pinned, used by this extension) or `.../liff/edge/2/sdk.js` (always the newest 2.x).
  <https://developers.line.biz/en/docs/liff/release-notes/>
- **Versions 2.20.0 - 2.31.0 are blocked** (XSS, CVE-2026-112148): since 2026-11-24 `liff.login()` fails on them and
  since 2026-11-25 their CDN paths answer 403. Never pin below 2.31.1. <https://developers.line.biz/en/news/2026/>
- The SDK's licence is the LINE Developers Agreement (using LIFF means agreeing to it). This repo does not ship the
  SDK; the game loads it from LINE's CDN.
- `liff.init({liffId})` must run on every page load, on the endpoint URL (or below it), before the URL changes.
- Errors are `LiffError {code, message}`; codes `INIT_FAILED`, `INVALID_ARGUMENT`, `UNAUTHORIZED`, `FORBIDDEN`,
  `INVALID_CONFIG`, `INVALID_ID_TOKEN`, `EXCEPTION_IN_SUBWINDOW`, `UNKNOWN` and HTTP-like `400/401/403/429/500`.
  <https://developers.line.biz/en/reference/liff/>

What each wrapped API needs (all from the LIFF reference):

| API | Works where / needs |
|---|---|
| `isInClient` | true only in the LIFF browser (LINE's in-app browser for LIFF), not LINE's normal in-app browser |
| `login` / `logout` | in the LIFF browser login is automatic; never call `login` there. External browsers redirect to LINE Login |
| `getAccessToken` (12 h) / `getIDToken` (1 h, needs `openid`) | **verify them on your server**, see below |
| `getProfile` | `profile` scope: `{userId, displayName, pictureUrl?, statusMessage?}` |
| `getFriendship` | `{friendFlag}` with the channel's linked LINE Official Account |
| `requestFriendship` (2.28+) | LIFF browser, Full size; templates `gameInfoTips`, `gameNotification`, `bonusItem`, `eventReward` |
| `sendMessages` | LIFF browser opened **from a chat** (1:1, group, room), `chat_message.write` scope, max 5 messages |
| `shareTargetPicker` | logged in, "shareTargetPicker" switched on in the console; resolves `{status:"success"}` or nothing (cancel) |
| `scanCodeV2` | "Scan QR" switched on; LIFF browser on iOS 14.3+ and Android (Full size); PCs and old iOS: external browser only |
| `openWindow` / `closeWindow` | `closeWindow` is not guaranteed in an external browser |
| `permanentLink.createUrlBy(url)` | `https://liff.line.me/{liffId}/{path}`; the URL must be under the endpoint URL |
| `permission.query / getGrantedAll / requestAll` | `requestAll` is MINI App only, needs channel consent simplification |
| `createShortcutOnHomeScreen` | **verified** MINI Apps only, from a user action, LINE 13.20+ |
| `iap.*` | verified MINI App, **Japan only**, LINE 15.6+, user with a Japanese phone number |

## Tokens must be checked on a server

LINE's docs: don't send `getProfile()` / `getDecodedIDToken()` data to your server as proof of identity; send the
token and verify it there. <https://developers.line.biz/en/docs/liff/using-user-profile/>

- Access token: `GET https://api.line.me/oauth2/v2.1/verify?access_token=...` -> check `client_id` is your channel
  ID and `expires_in > 0`; then `GET https://api.line.me/v2/profile` with `Authorization: Bearer <token>`.
- ID token: `POST https://api.line.me/oauth2/v2.1/verify` (form: `id_token`, `client_id`) -> `{sub (user id), name,
  picture, exp, aud...}`. <https://developers.line.biz/en/reference/line-login/>
- In-app purchase requires the server-side access-token check before it reserves a purchase.

## LINE MINI App rules that touch a game

- **What changes from plain LIFF:** Full size only; the **action button** in the header (the "..." menu with share
  and close) **cannot be hidden**; one web app per channel. Since October 2025 MINI Apps can also open in external
  browsers. <https://developers.line.biz/en/docs/line-mini-app/develop/develop-overview/>
- **Regions:** Japan, Taiwan, Thailand; one channel per region; the channel name must not contain "LINE".
- **Unverified vs verified:** a new channel is unverified (works by link; the header shows your domain). Verified
  adds the badge, "Recently used", LINE search, home-screen shortcut, Custom Path, channel consent simplification,
  service messages and in-app purchase.
- **Review (verified):** ~1-2 weeks; provider name = the company in your privacy policy; test scenarios for
  payments; Basic-auth credentials if restricted; **games with in-app purchase attach a declaration form (Japanese)**.
  The checklist also covers the icon, **landscape safe area**, loading icon, custom action button and performance.
  <https://developers.line.biz/en/docs/line-mini-app/submit/submission-guide/>
- **Performance:** Lighthouse Performance score **50 or more** (measured without LINE Login). No size limit is stated.
  A small GameMaker build (see the global speed/size rules) matters here.
  <https://developers.line.biz/en/docs/line-mini-app/develop/performance-guidelines/>
- **Policy** (revised 2026-10-14, <https://terms2.line.me/LINE_MINI_App?lang=en>): content safe for all ages;
  **gambling forbidden** (slot machines, anything that "remarkably arouses speculation"); games are not singled out.
- **Ads (Japan):** only LY Ads Network, direct ads, or ads LINE approves; in practice no third-party ad SDKs (so no
  Poki/CrazyGames/AdSense-style ads in the LINE build).
- **Payments:** selling paid items requires **LINE MINI App in-app purchase**: Japan only (service region and
  company), verified apps, consumable items in JPY through the App Store / Google Play. Your server reserves each
  purchase (gets an `orderId`), the game calls `liff.iap.createPayment({productId, orderId})`, and the item is granted
  only from LINE's "purchase complete" webhook (check `x-line-signature`, de-duplicate by `orderId`). LINE Pay ended
  in Japan on 2025-04-30 (still in Taiwan/Thailand).
  <https://developers.line.biz/en/docs/line-mini-app/in-app-purchase/overview/>
- **Service messages** (verified only): only to confirm the user's own action; **no ads or event notifications**.
- **Endpoint URL:** HTTPS, no `#fragment`. Plain LIFF apps can be Full / Tall / Compact; MINI Apps are Full.
- **Unconfirmed:** a games-only MINI App programme; exact pixel rules for the action button and landscape layout
  (the design pages were not read).

## What you (the user) need, and what you must do yourself

1. A **LINE account** and a **LINE Developers** login (<https://developers.line.biz/console/>), and a **provider**.
2. Either
   - a **LINE Login channel** with a LIFF app (quickest way to test; any country), or
   - a **LINE MINI App channel** (Japan/Taiwan/Thailand). Unverified: companies, Japanese sole proprietors, and
     individuals in JP/TW/TH. **Verified: companies or Japanese sole proprietors only, not individuals.** Taiwan and
     Thailand channels need LINE's approval. In-app purchase also needs a Japanese company.
     **Unconfirmed:** whether someone outside those three countries can create a MINI App channel at all (the policy
     suggests not).
3. An **HTTPS host** for the HTML5 build, registered as the LIFF app's endpoint URL.
4. Its **LIFF ID** (`1234567890-AbCdEfGh`), put in the extension option `liffId` or passed to `liff_init`.
5. In the console: scopes (`openid`, `profile`, `chat_message.write`), "shareTargetPicker" on, "Scan QR" on, and a
   linked LINE Official Account if you use friendship.

Creating accounts and channels, accepting LINE's agreements and the review are yours to do; nothing here does them.

## Testing tools

- `@line/liff-mock` 1.1.0 (Apache-2.0): a LIFF plugin; `liff.use(new LiffMockPlugin()); liff.init({liffId, mock:
  true})` fakes every API (default user "Brown"); `liff.$mock.set({...})` changes the answers. It runs **on top of the
  real SDK**, with no LINE account. The extension's mock mode uses it.
- `@line/liff-inspector` 1.0.3: remote DevTools for a real phone (no mocking).
- `@line/liff-cli` 0.5.0: creates/updates LIFF apps from the terminal and `serve`s a local HTTPS proxy (mkcert),
  useful to test on a phone against the real LINE app.

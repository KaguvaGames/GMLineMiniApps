"""Fills in the parts of GMLineMiniApps.yy that extgen does not write. Run it after every extgen run:
    python tools/patch_ext_yy.py source/GMLineMiniApps_gml/extensions/GMLineMiniApps/GMLineMiniApps.yy

- GMLineMiniApps is HTML5 only: the .ext placeholder (extgen's function list) goes to no target, and
  GMLineMiniApps.js (kind 5, HTML5) mirrors every function with externalName gmliff_js_<name>.
- The JS file's init function (gmliff_js_ext_init) starts loading the LIFF SDK at game start.
- The extension options (LIFF ID, SDK URL, mock mode...).
Idempotent: the options keep their GUIDs when they already exist (the IDE stores option values by GUID).
"""
import json, sys, copy, uuid

p = sys.argv[1]
d = json.load(open(p, encoding="utf-8"))
HTML5 = 32
SDK_URL = "https://static.line-scdn.net/liff/edge/versions/2.32.1/sdk.js"
MOCK_URL = "https://unpkg.com/@line/liff-mock@1.1.0/dist/umd/liff-mock.js"

d["description"] = "LINE MINI App / LIFF for GameMaker HTML5 games (LIFF SDK 2.32.1)"
d["license"] = "MIT"
d["extensionVersion"] = "1.0.0"
d["html5Props"] = True
d["HTML5CodeInjection"] = ""

ext = next(f for f in d["files"] if f["filename"] == "GMLineMiniApps.ext")
ext["copyToTargets"] = 0          # nothing native: the placeholder only carries extgen's function list
ext["ProxyFiles"] = []

funcs = []
for f in ext["functions"]:
    g = copy.deepcopy(f)
    g["externalName"] = "gmliff_js_" + f["name"].lstrip("_")
    g["kind"] = 5
    funcs.append(g)
assert any(f["name"] == "__GMLineMiniApps_invocation_handler" for f in funcs), "invocation handler missing"

js = {"$GMExtensionFile": "v1", "%Name": "", "constants": [], "copyToTargets": HTML5, "filename": "GMLineMiniApps.js",
      "final": "", "functions": funcs, "init": "gmliff_js_ext_init", "kind": 5, "name": "", "origname": "",
      "ProxyFiles": [], "resourceType": "GMExtensionFile", "resourceVersion": "2.0", "uncompress": False,
      "usesRunnerInterface": False}
d["files"] = [ext, js]

old = {o["name"]: o for o in d.get("options", [])}
def opt(name, kind, default, display, desc, hidden=False):
    o = old.get(name, {})
    return {"$GMExtensionOption": "", "%Name": name, "defaultValue": default, "description": desc,
            "displayName": display, "exportToINI": False, "extensionId": None,
            "guid": o.get("guid", str(uuid.uuid4())), "hidden": hidden, "listItems": [], "name": name,
            "optType": kind, "resourceType": "GMExtensionOption", "resourceVersion": "2.0"}
STRING, BOOL = 2, 0
d["options"] = [
    opt("liffId", STRING, "", "LIFF ID",
        "Your LIFF app's ID from the LINE Developers console (e.g. 1234567890-AbCdEfGh). Used when liff_init gets \"\"."),
    opt("withLoginOnExternalBrowser", BOOL, "False", "Log in automatically in external browsers",
        "liff.init's withLoginOnExternalBrowser: outside the LINE app, liff_init redirects to LINE Login at once."),
    opt("loadSdkAtStart", BOOL, "True", "Load the LIFF SDK at game start",
        "Starts downloading the LIFF SDK when the game starts, so liff_init and liff_is_in_client answer sooner."),
    opt("sdkUrl", STRING, SDK_URL, "LIFF SDK URL",
        "Pinned LIFF SDK. Never use 2.20.0 - 2.31.0 (blocked by LINE, CVE-2026-112148)."),
    opt("mockMode", STRING, "url", "Mock mode (off / url / always)",
        "off: never. url: when the page URL has liff_mock=1 (local tests). always: every run (never ship this)."),
    opt("mockUrl", STRING, MOCK_URL, "LIFF mock plugin URL", "@line/liff-mock (Apache-2.0), loaded only in mock mode."),
]
json.dump(d, open(p, "w", encoding="utf-8", newline="\n"), indent=2, ensure_ascii=False)
print("ok", len(funcs), "functions mirrored,", len(d["options"]), "options")

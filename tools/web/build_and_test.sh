#!/bin/bash
# Builds the demo's HTML5 zip with Igor (from a copy of the project, with GameNetworkingSockets/tools/html5_check),
# serves it and runs the autotest in headless Edge against the LIFF mock: index.html?liff_mock=1&autotest=1
#   bash tools/web/build_and_test.sh <work folder> [port]        (env CDP_PORT: Edge's debugging port, default 9347)
# Result: <work>/run/console.txt (LIFFTEST lines) and <work>/run/autotest.png. Exit 0 only with "fail=0".
# The page needs the internet: the LIFF SDK comes from static.line-scdn.net and the mock plugin from unpkg.com.
set -u
REPO="$(cd "$(dirname "$0")/../.." && pwd)"
W="${1:?work folder}"; PORT="${2:-18947}"
mkdir -p "$W"
powershell -ExecutionPolicy Bypass -File "D:/Github/GameNetworkingSockets/tools/html5_check/build_html5.ps1" \
  -Project "$(cygpath -w "$REPO/source/GMLineMiniApps_gml/GMLineMiniApps.yyp")" -Out "$(cygpath -w "$W")" || exit 1
rm -rf "$W/site" && mkdir -p "$W/site" && (cd "$W/site" && unzip -q ../out/game.zip) || { grep -iE "error" "$W/build.log" | head -30; exit 1; }
if ! curl -s -o /dev/null "http://127.0.0.1:$PORT/index.html"; then
  python "$REPO/tools/web/serve.py" "$W/site" "$PORT" > "$W/serve.log" 2>&1 &
  SERVER=$!
  trap 'kill $SERVER 2>/dev/null' EXIT
  sleep 1
fi
echo '[{"wait": 40000}, {"shot": "autotest"}]' > "$W/steps.json"
CDP_PORT="${CDP_PORT:-9347}" node "$REPO/tools/web/cdp.mjs" "http://127.0.0.1:$PORT/index.html?liff_mock=1&autotest=1" "$W/run" "$W/steps.json"
echo '[{"wait": 30000}, {"shot": "autotest_nomock"}]' > "$W/steps_nomock.json"
CDP_PORT="$(( ${CDP_PORT:-9347} + 1 ))" node "$REPO/tools/web/cdp.mjs" "http://127.0.0.1:$PORT/index.html?autotest=1" "$W/run_nomock" "$W/steps_nomock.json"
echo "== mock:";    grep -E "LIFFTEST (FAIL|DONE)|exception|Unhandled" "$W/run/console.txt"
echo "== no mock:"; grep -E "LIFFTEST (FAIL|DONE)|exception|Unhandled" "$W/run_nomock/console.txt"
grep -q "LIFFTEST DONE pass=[0-9]* fail=0" "$W/run/console.txt" && grep -q "LIFFTEST DONE pass=[0-9]* fail=0" "$W/run_nomock/console.txt"

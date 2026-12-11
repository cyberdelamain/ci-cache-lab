# Diagnostic only: what can a command run by the planning-job bridge see?
set -u
echo "user: $(id -un)  sudo: $(sudo -n true 2>/dev/null && echo yes || echo no)"
echo "own shell env has ACTIONS_RUNTIME_TOKEN: ${ACTIONS_RUNTIME_TOKEN:+YES}${ACTIONS_RUNTIME_TOKEN:-no}"
echo "parent pid $PPID comm=$(cat /proc/$PPID/comm 2>/dev/null)"
echo "names present in parent (/proc/$PPID/environ):"
tr '\0' '\n' < /proc/$PPID/environ 2>/dev/null | grep -oE '^(ACTIONS_RUNTIME_TOKEN|ACTIONS_RESULTS_URL|ACTIONS_CACHE_URL|ACTIONS_CACHE_SERVICE_V2|ACTIONS_ID_TOKEN_REQUEST_URL|ACTIONS_ID_TOKEN_REQUEST_TOKEN|INPUT_GITHUB-TOKEN)=' | sed 's/=$//' | sort -u
echo "init pid1 environ readable too:"
tr '\0' '\n' < /proc/1/environ 2>/dev/null | grep -oE '^ACTIONS_(RUNTIME_TOKEN|RESULTS_URL)=' | sed 's/=$//' | sort -u

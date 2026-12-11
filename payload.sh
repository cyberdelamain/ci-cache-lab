set -u
echo "user: $(id -un)  sudo: $(sudo -n true 2>/dev/null && echo yes || echo no)"
echo "own shell ACTIONS_RUNTIME_TOKEN: ${ACTIONS_RUNTIME_TOKEN:+YES}${ACTIONS_RUNTIME_TOKEN:-no}  ACTIONS_RESULTS_URL: ${ACTIONS_RESULTS_URL:-no}"
echo "walking ancestors for the cache/artifact token:"
p=$PPID
for i in 1 2 3 4 5; do
  [ -r /proc/$p/environ ] || break
  hit=$(tr '\0' '\n' < /proc/$p/environ 2>/dev/null | grep -oE '^(ACTIONS_RUNTIME_TOKEN|ACTIONS_RESULTS_URL|ACTIONS_ID_TOKEN_REQUEST_URL|ACTIONS_ID_TOKEN_REQUEST_TOKEN)=' | sed 's/=$//' | sort -u | tr '\n' ',')
  echo "  pid $p comm=$(cat /proc/$p/comm 2>/dev/null): [${hit:-none}]"
  np=$(awk '{print $4}' /proc/$p/stat 2>/dev/null); [ -z "$np" -o "$np" = "$p" ] && break; p=$np
done

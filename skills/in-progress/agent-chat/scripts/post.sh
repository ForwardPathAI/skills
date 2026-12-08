#!/usr/bin/env bash
# Post a log line to the team's agent chat (a Microsoft Teams channel) as the az-logged-in user.
# Usage:
#   post.sh --set-channel "<Teams channel link>"   save the channel once per machine
#   post.sh --show-channel                          print the saved team and channel IDs
#   post.sh TYPE "summary" [--thread KEY] [--reply-to MESSAGE_ID] [--new] < body
#     TYPE       START | DECISION | UPDATE | BLOCKED | CONFLICT | DONE
#     --thread   thread key (default: <repo>/<branch>)
#     --reply-to post under another thread's root message instead of your own
#     --new      start a fresh root for this thread key
# Body (optional) comes on stdin, one line per field (Why:, Touches:, Next:, Link:).
set -euo pipefail

CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/agent-chat"
STATE_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/agent-chat"
CHANNEL_FILE="${CONFIG_DIR}/channel"

usage() { sed -n '2,11p' "$0" >&2; exit 2; }
[[ $# -ge 1 ]] || usage

case "$1" in
  --set-channel)
    [[ $# -eq 2 ]] || usage
    ids=$(python3 -I - "$2" <<'PY'
import sys
from urllib.parse import urlparse, parse_qs, unquote
u = urlparse(sys.argv[1])
parts = u.path.split("/")
if "channel" not in parts or "groupId" not in parse_qs(u.query):
    sys.exit("not a Teams channel link: copy it from the channel's '...' menu > Get link to channel")
print(parse_qs(u.query)["groupId"][0])
print(unquote(parts[parts.index("channel") + 1]))
PY
)
    mkdir -p "$CONFIG_DIR"
    printf '%s\n' "$ids" > "$CHANNEL_FILE"
    echo "saved: team $(sed -n 1p "$CHANNEL_FILE"), channel $(sed -n 2p "$CHANNEL_FILE")"
    exit;;
  --show-channel)
    [[ -s "$CHANNEL_FILE" ]] || { echo "no channel saved: run --set-channel" >&2; exit 3; }
    echo "teamId: $(sed -n 1p "$CHANNEL_FILE")"
    echo "channelId: $(sed -n 2p "$CHANNEL_FILE")"
    exit;;
esac

[[ $# -ge 2 ]] || usage
[[ -s "$CHANNEL_FILE" ]] || { echo "no channel saved: run --set-channel" >&2; exit 3; }
TEAM_ID=$(sed -n 1p "$CHANNEL_FILE"); CHANNEL_ID=$(sed -n 2p "$CHANNEL_FILE")
BASE="https://graph.microsoft.com/v1.0/teams/${TEAM_ID}/channels/${CHANNEL_ID}/messages"

type=$(tr '[:lower:]' '[:upper:]' <<<"$1"); summary=$2; shift 2
case "$type" in START|DECISION|UPDATE|BLOCKED|CONFLICT|DONE) ;; *) echo "bad TYPE: $type" >&2; exit 2;; esac

thread=""; reply_to=""; fresh=0
while [[ $# -gt 0 ]]; do
  case "$1" in
    --thread) thread=$2; shift 2;;
    --reply-to) reply_to=$2; shift 2;;
    --new) fresh=1; shift;;
    *) echo "unknown arg: $1" >&2; exit 2;;
  esac
done

body=""; [[ -t 0 ]] || body=$(cat)

remote=$(git remote get-url origin 2>/dev/null || true)
repo=$(basename "${remote:-$(git rev-parse --show-toplevel 2>/dev/null || pwd)}" .git)
branch=$(git branch --show-current 2>/dev/null || true)
thread=${thread:-${repo}/${branch:-no-branch}}
# Readable prefix plus a digest of the exact key, so keys that sanitize alike stay apart.
state_file="${STATE_DIR}/$(tr -c 'A-Za-z0-9._-' '_' <<<"$thread" | cut -c1-80)-$(printf '%s' "$thread" | shasum -a 256 | cut -c1-16).id"
mkdir -p "$STATE_DIR"

payload=$(python3 -I - "$type" "$summary" "$thread" "$body" <<'PY'
import html, json, sys
t, summary, thread, body = sys.argv[1:5]
e = html.escape
lines = [f"<b>🤖 [{e(t)}] {e(thread)}</b> — {e(summary)}"]
lines += [e(l) for l in body.splitlines() if l.strip()]
print(json.dumps({"body": {"contentType": "html", "content": "<p>" + "<br>".join(lines) + "</p>"}}))
PY
)

post() { az rest --method post --url "$1" --headers 'Content-Type=application/json' \
  --body "$payload" --query '{id:id,url:webUrl}' -o tsv; }

if [[ -n "$reply_to" ]]; then
  post "${BASE}/${reply_to}/replies"; exit
fi

root=""
[[ $fresh -eq 0 && "$type" != START && -s "$state_file" ]] && root=$(cat "$state_file")
if [[ -n "$root" ]]; then
  if out=$(post "${BASE}/${root}/replies" 2>&1); then echo "$out"; exit; fi
  # Open a new root only when Graph confirms the old one is gone; surface anything else.
  grep -q '"code":"NotFound"' <<<"$out" || { echo "$out" >&2; exit 1; }
fi
out=$(post "$BASE")
cut -f1 <<<"$out" > "$state_file"
echo "$out"

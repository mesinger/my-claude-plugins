#!/bin/sh
# Write <dir>/metadata.json for a cut highlight.
# usage: metadata.sh <dir> <season> <episode> <title> <start> <end> <last name>...
set -eu
[ $# -ge 7 ] || { echo "usage: metadata.sh <dir> <season> <episode> <title> <start> <end> <last name>..." >&2; exit 1; }

dir=$1 season=$2 episode=$3 title=$4 start=$5 end=$6
shift 6

jq -n \
  --argjson season "$season" \
  --argjson episode "$episode" \
  --arg title "$title" \
  --arg start "$start" \
  --arg end "$end" \
  --arg createdAt "$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  '{season: $season, episode: $episode, title: $title,
    protagonists: $ARGS.positional,
    timestamp: {start: $start, end: $end}, createdAt: $createdAt}' \
  --args "$@" > "$dir/metadata.json"

echo "$dir/metadata.json"

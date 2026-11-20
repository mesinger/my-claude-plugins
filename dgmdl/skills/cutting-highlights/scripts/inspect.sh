#!/bin/sh
# Inspect a window of a video: frames, scene cuts and speech pauses, all in absolute video time.
# usage: inspect.sh <video> <from> <to> <outdir> [fps]
set -eu
[ $# -ge 4 ] || { echo "usage: inspect.sh <video> <from> <to> <outdir> [fps]" >&2; exit 1; }
. "$(dirname "$0")/timecode.sh"

video=$1
from=$(to_sec "$2")
dur=$(awk -v a="$from" -v b="$(to_sec "$3")" 'BEGIN { print b - a }')
out=$4
fps=${5:-1}

rm -rf "$out"
mkdir -p "$out"

ffmpeg -nostdin -hide_banner -loglevel error -ss "$from" -t "$dur" -i "$video" \
  -vf "fps=$fps,scale=640:-2" -q:v 4 "$out/raw_%04d.jpg"

echo "== frames (file = absolute timestamp)"
for f in "$out"/raw_*.jpg; do
  n=$(basename "$f" .jpg | sed 's/^raw_0*//')
  t=$(awk -v a="$from" -v n="$n" -v r="$fps" 'BEGIN { print a + (n - 1) / r }')
  name="$out/at_$(to_tc "$t" | tr ':' '-').jpg"
  mv "$f" "$name"
  echo "$name"
done

echo "== scene cuts"
ffmpeg -nostdin -hide_banner -ss "$from" -t "$dur" -i "$video" -an \
  -vf "scdet=threshold=10" -f null - 2>&1 |
  sed -n 's/.*lavfi\.scd\.time: *\([0-9.]*\).*/\1/p' |
  while read -r t; do to_tc "$(awk -v a="$from" -v t="$t" 'BEGIN { print a + t }')"; echo; done

echo "== speech pauses (silence >= 0.3s)"
ffmpeg -nostdin -hide_banner -ss "$from" -t "$dur" -i "$video" -vn \
  -af "silencedetect=noise=-30dB:d=0.3" -f null - 2>&1 |
  sed -n 's/.*silence_start: *\([0-9.-]*\).*/start \1/p; s/.*silence_end: *\([0-9.]*\).*/end \1/p' |
  while read -r kind t; do
    printf '%s %s\n' "$kind" "$(to_tc "$(awk -v a="$from" -v t="$t" 'BEGIN { s = a + t; print (s < a ? a : s) }')")"
  done

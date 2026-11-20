#!/bin/sh
# Cut [start, end] into <video dir>/highlights/<folder>/<title>/<title>.mp4 and print the output path.
# <end> is a timestamp (MM:SS, HH:MM:SS) or a plain number of seconds counted from <start>.
# usage: cut.sh <video> <start> <end> <folder> <title>
set -eu
[ $# -eq 5 ] || { echo "usage: cut.sh <video> <start> <end> <folder> <title>" >&2; exit 1; }
. "$(dirname "$0")/timecode.sh"

video=$1
start=$(to_sec "$2")
case $3 in
  *:*) dur=$(awk -v a="$start" -v b="$(to_sec "$3")" 'BEGIN { print b - a }') ;;
  *) dur=$3 ;;
esac
awk -v d="$dur" 'BEGIN { exit !(d > 0) }' || { echo "end must be after start" >&2; exit 1; }

folder=$(printf '%s' "$4" | tr '/:' '--')
name=$(printf '%s' "$5" | tr '/:' '--')
outdir="$(cd "$(dirname "$video")" && pwd)/highlights/$folder/$name"
out="$outdir/$name.mp4"
mkdir -p "$outdir"

# Copy the audio unchanged when MP4 can hold it; re-encode it otherwise.
acodec=$(ffprobe -v error -select_streams a:0 -show_entries stream=codec_name -of csv=p=0 "$video")
case $acodec in
  aac|mp3|ac3|eac3|alac) audio="-c:a copy" ;;
  *) audio="-c:a aac -b:a 192k" ;;
esac

# Re-encode the video so the cut lands on the exact frame instead of the nearest keyframe.
# shellcheck disable=SC2086
ffmpeg -nostdin -hide_banner -loglevel error -y -ss "$start" -t "$dur" -i "$video" \
  -map 0:v:0 -map '0:a:0?' -c:v libx264 -preset slow -crf 16 $audio \
  -movflags +faststart "$out"

echo "$out"

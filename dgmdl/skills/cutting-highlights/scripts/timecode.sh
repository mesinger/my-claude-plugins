# Sourced helpers. to_sec: "SS", "MM:SS" or "HH:MM:SS" (decimals allowed) -> seconds.
to_sec() {
  echo "$1" | awk -F: '{ s = 0; for (i = 1; i <= NF; i++) s = s * 60 + $i; print s }'
}

# to_tc: seconds -> "MM:SS.s"
to_tc() {
  awk -v s="$1" 'BEGIN { printf "%02d:%04.1f", int(s / 60), s - int(s / 60) * 60 }'
}

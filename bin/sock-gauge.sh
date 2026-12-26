#!/bin/sh
set -eu
sock="${1:-/tmp/cron-diff.sock}"
nc -U "$sock" | awk '{
  printf "cron_diff_events_total{pane=\"%s\"} %d\n", $1, $2
  fflush()
}'
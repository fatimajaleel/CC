#!/usr/bin/env bash
LOG=/var/log/backend-health.log
while true; do
  for b in web-1:10.0.10.14 web-2:10.0.10.191 web-3:10.0.10.218; do
    name=${b%%:*}
    ip=${b##*:}
    if curl -fsS --max-time 5 -o /dev/null "http://$ip/"; then
      echo "$(date '+%F %T') $name $ip HEALTHY" >> "$LOG"
    else
      echo "$(date '+%F %T') ALERT: $name $ip FAILED" >> "$LOG"
    fi
  done
  sleep 30
done

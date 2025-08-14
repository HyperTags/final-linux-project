#!/bin/bash
set -e
LOG_FILE="/home/$USER/myproject/logs/monitor_system.log"
log() { echo "$(date): $1" >> "$LOG_FILE"; }
check_disk() {
  usage=$(df -h / | tail -1 | awk '{print $5}')
  [ "${usage%\%}" -gt 80 ] && log "High disk: $usage"
}
check_cpu() {
  load=$(uptime | awk -F'average:' '{print $2}' | awk '{print $1}' | tr -d ',')
  [ "$(echo "$load > 1.0" | bc -l)" -eq 1 ] && log "High CPU: $load"
}


check_disk
check_cpu

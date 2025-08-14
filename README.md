# Final Project: System Monitoring Tool
## Overview
Monitors disk and CPU usage, logs alerts, runs every 10 minutes.
## Requirements
- Ubuntu 24.04
- bc: `sudo apt install bc`
- Optional: Docker, DigitalOcean
## Setup
1. Copy `monitor_system.sh` to `~/myproject/scripts`
2. Run: `chmod +x monitor_system.sh`, `./monitor_system.sh`
3. Schedule: Add to `crontab -e`
## Usage
- Check logs: `tail ~/myproject/logs/monitor_system.log`
## Troubleshooting
- No logs? Verify cron: `crontab -l`
- Script fails? Run `shellcheck monitor_system.sh`

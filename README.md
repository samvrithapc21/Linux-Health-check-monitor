# Linux Health Check Monitor

A lightweight Bash script that checks essential Linux system health metrics—including uptime, CPU load, memory usage, disk utilization, and top memory-consuming processes—in a single terminal report.

## Features
- Displays system hostname, current date/time, and uptime
- Reports real-time CPU usage percentage
- Summarizes RAM usage and root (`/`) disk space utilization
- Lists the top 5 memory-consuming processes

## How to Run
```bash
chmod +x monitor.sh
./monitor.sh

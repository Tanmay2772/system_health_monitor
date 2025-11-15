#!/bin/bash

# Correct log directory path
LOG_DIR="/home/tanmay/shell_scripting/Shell_Scripting/system_health_monitor/logs"
mkdir -p "$LOG_DIR"

# Correct timestamp format (NO space after +)
LOG_FILE="$LOG_DIR/system_report_$(date +'%Y-%m-%d_%H-%M').log"

echo "================== System Health Report ======================" >> "$LOG_FILE"
echo "Generated on: $(date)" >> "$LOG_FILE"
echo "" >> "$LOG_FILE"

echo "CPU Usage:" >> "$LOG_FILE"
top -bn1 | grep "Cpu(s)" >> "$LOG_FILE"
echo "" >> "$LOG_FILE"

echo "Memory Usage:" >> "$LOG_FILE"
free -h >> "$LOG_FILE"
echo "" >> "$LOG_FILE"

echo "Disk Usage:" >> "$LOG_FILE"
df -h >> "$LOG_FILE"
echo "" >> "$LOG_FILE"

echo "Uptime:" >> "$LOG_FILE"
uptime >> "$LOG_FILE"
echo "" >> "$LOG_FILE"

echo "Network Info:" >> "$LOG_FILE"
ip a >> "$LOG_FILE"   # corrected (ip -a is wrong)
echo "" >> "$LOG_FILE"

echo "Report saved to $LOG_FILE"


LOG_FILE="system_health.log"

CPU_THRESHOLD=80
MEMORY_THRESHOLD=80
DISK_THRESHOLD=80
PROCESS_THRESHOLD=200

echo "================================="
echo "         SYSTEM HEALTH MONITOR"
echo "================================="

ALERTS=0

#CPU USAGE
CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}' | cut -d'.' -f1)

echo "CPU Usage: ${CPU_USAGE}%"

if [ "$CPU_USAGE" -gt "$CPU_THRESHOLD" ]; then
    echo "ALERT: High CPU usage!"
    ALERTS=$((ALERTS + 1))
fi

#MEMORY USAGE
MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.0f", $3/$2 * 100}')

echo "Memory Usage: ${MEMORY_USAGE}%"

if [ "$MEMORY_USAGE" -gt "$MEMORY_THRESHOLD" ]; then
   echo "ALERT: High memory usage!"
   ALERTS=$((ALERTS + 1))
fi

#DISK USAGE
DISK_USAGE=$(df / | awk 'NR==2 {gsub("%","",$5);print $5}')

echo "Disk Usage: ${DISK_USAGE}%"

if [ "$DISK_USAGE" -gt "$DISK_THRESHOLD" ]; then
   echo "ALERT: High disk usage!"
   ALERTS=$((ALERTS + 1))
fi

#Running Processes
PROCESS_COUNT=$(ps -e --no-headers | wc -l)

echo "Running Processes: ${PROCESS_COUNT}"

if [ "$PROCESS_COUNT" -gt "$PROCESS_THRESHOLD" ]; then
   echo "ALERT: High number of running processes!"
   ALERTS=$((ALERTS + 1))
fi

#Summary
if [ "$ALERTS" -eq 0 ]; then
   echo "STATUS: System is healthy."
else  
   echo "STATUS: $ALERTS alert(s) detected."
fi

{
   echo "==== $(date) ===="
   echo "CPU: ${CPU_USAGAE}%"
   echo "Memory: ${MEMORY_USAGE}%"
   echo "Disk: ${DISK_USAGE}%"
   echo "Processes: ${PROCESS_COUNT}"
   echo "Alerts: ${ALERTS}"
   echo
} >> "$LOG_FILE"

echo "Report saved to $LOG_FILE"

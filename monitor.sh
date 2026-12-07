LOG_DIR="logs"
mkdir -p "$LOG_DIR"

LOG_FILE="$LOG_DIR/monitor_$(date +%Y%m%d_%H%M%S).log"

{
    echo "=================================="
    echo "       LINUX SERVER MONITOR"
    echo "=================================="

    echo ""
    echo "DATE AND TIME:"
    date

    echo ""
    echo "HOSTNAME:"
    hostname

    echo ""
    echo "CURRENT USER:"
    whoami

    echo ""
    echo "CPU LOAD:"
    uptime

    echo ""
    echo "MEMORY USAGE:"
    free -h

    echo ""
    echo "DISK USAGE:"
    df -h /

    echo ""
    echo "=================================="
    echo "       MONITORING COMPLETED"
    echo "=================================="

} | tee "$LOG_FILE"

echo ""
echo "Report saved to: $LOG_FILE"

# Resource alerts
MEMORY_THRESHOLD=80
DISK_THRESHOLD=80

MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.0f", $3/$2 * 100}')
DISK_USAGE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

echo "----- RESOURCE ALERTS -----"

if [ "$MEMORY_USAGE" -ge "$MEMORY_THRESHOLD" ]; then
    echo "WARNING: High memory usage: ${MEMORY_USAGE}%"
else
    echo "Memory usage is normal: ${MEMORY_USAGE}%"
fi

if [ "$DISK_USAGE" -ge "$DISK_THRESHOLD" ]; then
    echo "WARNING: High disk usage: ${DISK_USAGE}%"
else
    echo "Disk usage is normal: ${DISK_USAGE}%"
fi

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

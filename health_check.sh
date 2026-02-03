#!/bin/bash

echo "=========================================="
echo "RASPBERRY PI SYSTEM STATUS CHECK"
echo "=========================================="
echo ""

echo "1. CURRENT TOP PROCESSES (CPU & Memory):"
echo "----------------------------------------"
top -b -n 1 | head -n 20

echo ""
echo "2. PYTHON/PIP PROCESSES:"
echo "----------------------------------------"
ps aux | grep -E 'python|pip|gcc|cc1' | grep -v grep

echo ""
echo "3. MEMORY USAGE:"
echo "----------------------------------------"
free -h

echo ""
echo "4. CPU TEMPERATURE (if available):"
echo "----------------------------------------"
if [ -f /sys/class/thermal/thermal_zone0/temp ]; then
    temp=$(cat /sys/class/thermal/thermal_zone0/temp)
    echo "CPU Temperature: $((temp/1000))°C"
else
    echo "Temperature sensor not found"
fi

echo ""
echo "5. DISK USAGE:"
echo "----------------------------------------"
df -h | grep -E 'Filesystem|/dev/root|/dev/mmcblk'

echo ""
echo "6. NETWORK CONNECTIONS (checking for suspicious activity):"
echo "----------------------------------------"
netstat -tuln | head -n 20

echo ""
echo "7. RECENT SYSTEM LOG ERRORS:"
echo "----------------------------------------"
journalctl -p err -n 20 --no-pager 2>/dev/null || dmesg | tail -n 20

echo ""
echo "8. WHAT'S USING THE MOST CPU RIGHT NOW:"
echo "----------------------------------------"
ps aux --sort=-%cpu | head -n 10

echo ""
echo "9. WHAT'S USING THE MOST MEMORY RIGHT NOW:"
echo "----------------------------------------"
ps aux --sort=-%mem | head -n 10

echo ""
echo "=========================================="
echo "ANALYSIS COMPLETE"
echo "=========================================="
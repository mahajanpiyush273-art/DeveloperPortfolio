#!/bin/bash
# Author: Piyush Mahajan (Roll No: 2601730165)
# Script: sysinfo.sh - Prints a system information report.

echo "============================================================"
echo "System Information Report"
echo "Name: Piyush Mahajan | Roll No: 2601730165 | Date: $(date)"
echo "============================================================"

CPU_MODEL=$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2}')
CPU_CORES=$(lscpu | awk -F: '/Core\(s\) per socket/ {gsub(/^[ \t]+/, "", $2); print $2}')
CPU_THREADS=$(lscpu | awk -F: '/^CPU\(s\):/ {gsub(/^[ \t]+/, "", $2); print $2}')

echo ""
echo "CPU Information:"
echo "Model   : $CPU_MODEL"
echo "Cores   : $CPU_CORES physical cores ($CPU_THREADS logical CPUs)"

echo ""
echo "Memory Usage:"
free -h | awk '/^Mem:/ {print "Total   : " $2 "\nUsed    : " $3}'

echo ""
echo "Top 3 Processes by CPU Usage:"
printf "%-8s %-10s %-8s %-8s %s\n" "PID" "USER" "%CPU" "%MEM" "COMMAND"
ps -eo pid,user,%cpu,%mem,comm --no-headers | sort -k3 -nr | head -n 3 | awk '{printf "%-8s %-10s %-8s %-8s %s\n", $1, $2, $3, $4, $5}'

echo ""
echo "============================================================"
echo "Report generated successfully."
echo "============================================================"

#!/bin/bash
# Author: YOUR NAME (Roll No: YOUR_ROLL_NO)
# Description: Prints a formatted system information report.

NAME="YOUR NAME"
ROLL="YOUR_ROLL_NO"

echo "========================================"
echo "Name: $NAME | Roll No: $ROLL | Date: $(date '+%d %B %Y %I:%M:%S %p')"
echo "========================================"

echo "--- CPU ---"
echo "Model : $(lscpu | awk -F': +' '/Model name/ {print $2; exit}')"
echo "Cores : $(nproc)"

echo "--- Memory ---"
free -h | awk '/^Mem:/ {print "Total: " $2 " | Used: " $3}'

echo "--- Top 3 Processes by CPU ---"
ps aux --sort=-%cpu | head -4 | awk '{printf "%-12s %-8s %-6s %s\n", $1, $2, $3, $11}'

echo "========================================"
echo "Report generated successfully."

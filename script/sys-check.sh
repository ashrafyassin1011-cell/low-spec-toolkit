#!/usr/bin/env bash
# Lightweight system health & hardware check for low-spec Linux machines

echo "=========================================="
echo "      LOW-SPEC TOOLKIT - SYS CHECK        "
echo "=========================================="

echo -e "\n[OS & KERNEL]"
grep -E '^(PRETTY_NAME)=' /etc/os-release | cut -d= -f2 | tr -d '"'
uname -r

echo -e "\n[CPU]"
lscpu | grep "Model name:" | sed 's/Model name:[ \t]*//'

echo -e "\n[MEMORY (RAM)]"
free -h | awk '/^Mem:/ {print "Used: " $3 " / Total: " $2 " (Available: " $7 ")"}'

echo -e "\n[DISK USAGE]"
df -h / | awk 'NR==2 {print "Root (/): " $3 " used of " $2 " (" $5 " full)"}'

echo -e "\n[TEMPERATURES]"
if command -v sensors &> /dev/null; then
    sensors | grep -E 'Package id 0:|Core 0:|temp1:' | head -n 4
else
    echo "lm-sensors not installed (run: sudo dnf install lm_sensors or sudo apt install lm-sensors)"
fi

echo -e "\n=========================================="

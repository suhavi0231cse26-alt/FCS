#!/usr/bin/env bash
# Practical 13: System performance monitoring (top, htop, vmstat, iostat, free)
set +e

echo "=== Memory & Swap Usage ==="
free -h

echo "=== Snapshot of Top Processes ==="
top -b -n 1 | head -n 15

echo "=== Virtual Memory & CPU Activity ==="
vmstat 1 3

echo "=== Disk I/O Activity ==="
if command -v iostat >/dev/null 2>&1; then
    iostat
else
    echo "iostat not installed. Install with: sudo apt update && sudo apt install -y sysstat"
fi

echo "=== Top CPU Consuming Processes ==="
ps aux --sort=-%cpu | head -n 6

echo "=== htop Version ==="
if command -v htop >/dev/null 2>&1; then
    htop --version
    echo "Run 'htop' interactively and press F10 or q to quit."
else
    echo "htop not installed. Install with: sudo apt update && sudo apt install -y htop"
fi

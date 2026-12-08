#!/usr/bin/env bash
# Practical 4: Basic and user status commands
set +e

echo "=== User Identity & Session ==="
whoami
id
id -un
who -H
tty

echo "=== System Telemetry & Environment ==="
uname -a
uptime -p
free -h
hostname
date +"%Y-%m-%d %H:%M:%S"
cal

echo "=== Help & Documentation ==="
man -f ls || whatis ls
man whoami | head -n 12
bash -c "help cd | head -n 6"

# Privilege & Power (run interactively / when authorized):
# sudo -l
# su - <username>
# clear
# sudo reboot  (not executed in automated script)

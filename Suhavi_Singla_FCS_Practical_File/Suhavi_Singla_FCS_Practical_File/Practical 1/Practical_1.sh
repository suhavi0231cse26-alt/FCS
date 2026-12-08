#!/usr/bin/env bash
# Practical 1: Linux verification, GCC compilation, time stamping, and Makefile automation
set -e

echo "=== 1(a) Linux System Verification ==="
lsb_release -a || true
uname -a
hostname
whoami
date

echo "=== 1(b) GCC Version & Single-File Compilation ==="
gcc --version | head -n 1
gcc -Wall -c hello.c -o hello.o
gcc -Wall -o hello hello.o
./hello

echo "=== 1(c) File Time Stamping ==="
touch File2.txt
stat File2.txt
touch -a -t 200010192015.16 File2.txt
touch -m -t 202210181920.10 File2.txt
stat File2.txt
rm -f File2.txt

echo "=== 1(c) Automating Multi-File Build with Makefile ==="
make clean
make
./test.exe
make clean
rm -f hello hello.o

#!/usr/bin/env bash
# Practical 2: Basic Linux OS Commands (ls, cd, cp, mv, rm, cat, less, whereis, whatis)
set -e

mkdir -p ~/linux_lab/docs
cd ~/linux_lab
pwd
ls -la

echo "Line 1: Linux system administration" > sample.txt
echo "Line 2: Command line interface basics" >> sample.txt

cp -v sample.txt docs/sample_backup.txt
mv -v sample.txt primary.txt
cat -n primary.txt

# Interactive paginated viewer (run manually): less /etc/passwd
head -n 5 /etc/passwd

whereis ls
whatis cat || true
whatis less || true

cd ~
rm -rf ~/linux_lab

#!/usr/bin/env bash
# Practical 12: Basic Linux operations inside Oracle VirtualBox VM (Ubuntu-Lab)
set -e

pwd
ls
mkdir -p lab
cd lab
echo "Virtualization Lab" > test.txt
cat test.txt
uname -a
free -h

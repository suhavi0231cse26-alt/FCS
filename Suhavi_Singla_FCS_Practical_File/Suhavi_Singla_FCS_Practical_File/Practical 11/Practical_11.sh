#!/usr/bin/env bash
# Practical 11: Linux operations on Ubuntu Google Cloud Compute Engine VM (cloud-lab-vm)
set -e

pwd
ls
mkdir -p cloudlab
cd cloudlab
echo "Cloud Computing Lab" > test.txt
cat test.txt

whoami
free -h
df -h
uname -a

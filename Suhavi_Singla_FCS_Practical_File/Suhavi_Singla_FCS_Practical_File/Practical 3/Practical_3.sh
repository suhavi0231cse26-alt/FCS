#!/usr/bin/env bash
# Practical 3: Directory-oriented commands (cd, pwd, mkdir, rmdir)
set -e

WORK_DIR=$(mktemp -d)
cd "$WORK_DIR"
pwd

mkdir -pm 755 app/build/logs/2026
ls -R app

cd app/build
pwd
cd -
pwd

mkdir -p /tmp/suhavi_real_dir
ln -s /tmp/suhavi_real_dir link_dir
cd link_dir
pwd -L
pwd -P
cd ..

mkdir -p grandparent/parent/nested
rmdir -pv grandparent/parent/nested

rm -rf "$WORK_DIR" /tmp/suhavi_real_dir

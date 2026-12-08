#!/usr/bin/env bash
# Practical 6: Linux memory management commands and allocation system calls
set -e

free -h
vmstat 1 3

gcc -Wall sbrk_demo.c -o sbrk_demo
./sbrk_demo

gcc -Wall malloc_threshold_demo.c -o malloc_threshold_demo
./malloc_threshold_demo

gcc -Wall rss_virt_demo.c -o rss_virt_demo
echo "Run ./rss_virt_demo interactively and inspect with: pmap -x <PID>"

rm -f sbrk_demo malloc_threshold_demo rss_virt_demo

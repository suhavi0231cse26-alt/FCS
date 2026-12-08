#!/usr/bin/env bash
# Practical 10: Cloud Computing Service Models (Part A - IaaS VM commands on GCE)
# Run inside the 'cloud-lab' Ubuntu VM on Google Compute Engine via SSH

set -e
pwd
ls
mkdir -p cloudlab
cd cloudlab
echo "Hello Cloud" > test.txt
cat test.txt

# Part B (PaaS): Google App Engine - deploy application without managing OS/servers.
# Part C (SaaS): Google Docs - create, edit, save, and share a document online.

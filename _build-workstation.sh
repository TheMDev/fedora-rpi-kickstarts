#!/bin/sh

time sudo appliance-creator --config=fedora-disk-workstation.ks --name="fedora-workstation-$(rpm --eval '%{_target_cpu}')-f42-$(date +%Y%m%d)" --format=raw --no-compress --outdir=$PWD --cache=cache-42 --debug --verbose --version=42 --release=42 2>&1 | tee build-42-1w.log

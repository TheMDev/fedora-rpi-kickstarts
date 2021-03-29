#!/bin/sh

time sudo appliance-creator --config=fedora-disk-workstation.ks --name="fedora-workstation-$(rpm --eval '%{_target_cpu}')-f43-$(date +%Y%m%d)" --format=raw --no-compress --outdir=$PWD --cache=cache-43 --debug --verbose --version=43 --release=43 2>&1 | tee build-43-1w.log

#!/bin/sh
#

wget -O /tmp/multi-stalkerpro.tar.gz "https://gitlab.com/hmeng80/extensions/-/raw/main/multistalker/multistalkerpro_1.1arm.tar.gz"

tar -xzf /tmp/*.tar.gz -C /

rm -r /tmp/multi-stalkerpro.tar.gz

killall -9 enigma2

sleep 2;

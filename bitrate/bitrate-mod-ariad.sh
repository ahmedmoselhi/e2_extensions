#!/bin/sh
#
echo ''
echo '************************************************************'
echo "**                         STARTED                        **"
echo '************************************************************'
echo "**                 Uploaded by: Haitham                   **"
echo "************************************************************"
echo ''
sleep 2s

wget -O /tmp/bitrate-mod-ariad-1.0.tar.gz "https://gitlab.com/hmeng80/extensions/-/raw/main/bitrate/bitrate-mod-ariad-1.0.tar.gz"

tar -xzf /tmp/*.tar.gz -C /

rm -r /tmp/bitrate-mod-ariad-1.0.tar.gz

sleep 1;
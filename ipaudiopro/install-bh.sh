#!/bin/sh
#
echo ''
echo '************************************************************'
echo "**                         STARTED                        **"
echo '************************************************************'
echo "**                 Uploaded by: Haitham                   **"
echo "************************************************************"
echo ''
sleep 3s

wget -O /tmp/IPAudioProBH.tar.gz "https://gitlab.com/hmeng80/extensions/-/raw/main/ipaudiopro/IPAudioProBH.tar.gz"

tar -xzf /tmp/*.tar.gz -C /

rm -r /tmp/IPAudioProBH.tar.gz

sleep 2;
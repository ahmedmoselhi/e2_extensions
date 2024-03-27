#!/bin/sh
echo ''
echo '************************************************************'
echo "**                         STARTED                        **"
echo '************************************************************'
echo "**                 Uploaded by: Haitham                   **"
echo "************************************************************"
echo ''
sleep 1s

wget -O /tmp/multi-stalkerpro_1.1+git44+33d80840+33d80844fb-r0.tar.zst "https://gitlab.com/hmeng80/extensions/-/raw/main/multistalker/multistalkerpro%20arm3.12/multi-stalkerpro_1.1+git44+33d80840+33d80844fb-r0.tar.zst"

tar -xzf /tmp/*.tar.zst -C /

rm -r /tmp/multi-stalkerpro_1.1+git44+33d80840+33d80844fb-r0.tar.zst

wget -O /tmp/fuzzywuzzy_0.18.0-r0.tar.zst "https://gitlab.com/hmeng80/extensions/-/raw/main/multistalker/multistalkerpro%20arm3.12/fuzzywuzzy_0.18.0-r0.tar.zst"

tar -xzf /tmp/*.tar.gz -C /

rm -r /tmp/fuzzywuzzy_0.18.0-r0.tar.zst

wget -O /tmp/levenshtein_0.12.0-r0.tar.zst "https://gitlab.com/hmeng80/extensions/-/raw/main/multistalker/multistalkerpro%20arm3.12/levenshtein_0.12.0-r0.tar.zst?"

tar -xzf /tmp/*.tar.zst -C /

rm -r /tmp/levenshtein_0.12.0-r0.tar.zst

wget -O /tmp/rarfile_4.1-r0.tar.zst "https://gitlab.com/hmeng80/extensions/-/raw/main/multistalker/multistalkerpro%20arm3.12/rarfile_4.1-r0.tar.zst"

tar -xzf /tmp/*.tar.zst -C /

rm -r /tmp/rarfile_4.1-r0.tar.zst

sleep 2;
echo "############ INSTALLATION COMPLETED ########"
echo "############ RESTARTING... #################" 
init 4
sleep 2
init 3
exit 0

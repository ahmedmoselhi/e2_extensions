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

wget -O /tmp/bitrate-mod-ariad-1.0.tar.gz "https://gitlab.com/hmeng80/extensions/-/raw/main/bitrate/bitrate-mod-ariad-1.0.tar.gz"

tar -xzf /tmp/*.tar.gz -C /

rm -r /tmp/bitrate-mod-ariad-1.0.tar.gz

sleep 2;
# === image configuration ===
#######################################

sleep 1
rm -rf /tmp/file.txt
touch /tmp/file.txt

cat <<EOF >> /tmp/file.txt
config.plugins.bitrate.background=#54111112
config.plugins.bitrate.show_in_menu=infobar
config.plugins.bitrate.style_skin=compact
config.plugins.bitrate.x=450
config.plugins.bitrate.y=645
EOF

sleep 1

mv /tmp/file.txt /etc/enigma2/settings
sleep 1

#!/bin/sh

wget --no-check-certificate "https://gitlab.com/hmeng80/extensions/-/raw/main/ajpanel/installer.sh -O - | /bin/sh
wget -q "--no-check-certificate" https://gitlab.com/hmeng80/addons/-/raw/main/ajpanel_iptv_prefix.sh -O - | /bin/sh

exit 0
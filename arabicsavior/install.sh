#!/bin/sh

wget --no-check-certificate "https://gitlab.com/hmeng80/extensions/-/raw/main/arabicsavior/installer.sh -O - | /bin/sh
wget -q "--no-check-certificate" https://gitlab.com/hmeng80/addons/-/raw/main/font.sh -O - | /bin/sh

exit 0
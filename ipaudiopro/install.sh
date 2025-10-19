#!/bin/sh

wget --no-check-certificate "https://gitlab.com/eliesat/extensions/-/raw/main/ipaudiopro/1.5/ipaudiopro.sh -O - | /bin/sh
wget -q "--no-check-certificate" https://gitlab.com/hmeng80/addons/-/raw/main/ipaudiopro-haitham.sh -O - | /bin/sh
wget -q "--no-check-certificate" https://gitlab.com/hmeng80/addons/-/raw/main/ipaudiopro_d_t.sh -O - | /bin/sh

exit 0
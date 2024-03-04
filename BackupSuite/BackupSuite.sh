#!/bin/sh

if [ -d /usr/lib/enigma2/python/Plugins/Extensions/BackupSuite ]; then
echo "> removing package please wait..."
sleep 3s 
rm -rf /usr/lib/enigma2/python/Plugins/Extensions/BackupSuite >/dev/null 2>&1
opkg remove enigma2-plugin-extensions-backupsuite
opkg remove enigma2-plugin-extensions-backupsuite

echo ''
echo '************************************************************'
echo '**                      Removed Finished           **'                     
echo '************************************************************'
echo "**                 Uploaded by: Haitham                   **"
echo "************************************************************"
echo ''
sleep 3s

else

#config
plugin=backupsuite
version=3.0-r0
url=https://gitlab.com/hmeng80/extensions/-/raw/main/BackupSuite/BackupSuite.tar.gz
package=/var/volatile/tmp/$plugin-$version.tar.gz

echo "> Downloading $plugin-$version package  please wait ..."
sleep 3s
#check mounted storage
msp=("/media/hdd" "/media/usb" "/media/usb")
for ms in "${msp[@]}"; do
if [ -d "$ms" ]; then
echo ""
break
fi
done
if [ -z "$ms" ]; then
echo "> Mount your external memory and try again"
exit 1
else
url=https://gitlab.com/hmeng80/extensions/-/blob/main/BackupSuite/backupstick.txt
#remove unnecessary files and folders
if [  -d "/CONTROL" ]; then
rm -r  /CONTROL >/dev/null 2>&1
fi
rm -rf /control >/dev/null 2>&1
rm -rf /postinst >/dev/null 2>&1
rm -rf /preinst >/dev/null 2>&1
rm -rf /prerm >/dev/null 2>&1
rm -rf /postrm >/dev/null 2>&1
rm -rf /tmp/*.ipk >/dev/null 2>&1
rm -rf /tmp/*.tar.gz >/dev/null 2>&1

wget -O $package --no-check-certificate $url
tar -xzf $package -C /
extract=$?
rm -rf $package >/dev/null 2>&1

echo ''
if [ $extract -eq 0 ]; then 
echo "> $plugin-$version package installed successfully"
echo "> Uploaded By Haitham "
sleep 3s
else
echo "> $plugin-$version package installation failed"
sleep 3s
fi

fi
exit 0
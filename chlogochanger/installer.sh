echo '======================================================'
echo '           Plugin BY- BAHAA LINUXCODE \n               '
echo '                Channel Logo CHanger                  '
echo '======================================================'
sleep 2
wget --no-check-certificate "https://raw.githubusercontent.com/Bahaa-E2/CH.Logo.Changer/main/CHLogoChanger.tar.gz" -O /tmp/CHLogoChanger.tar.gz
tar -xf /tmp/CHLogoChanger.tar.gz -C /tmp
CHECK='/tmp/check';uname -m > "$CHECK";python -c"import platform; print(platform.python_version())" -m >> "$CHECK"
if grep -qs -i 'mips' "$CHECK"; then ARCHH=$"_MIPS_" ; elif grep -qs -i 'armv7l' "$CHECK"; then ARCHH=$"_ARM_";  elif grep -qs -i 'aarch64' "$CHECK"; then ARCHH=$"_ARCH64_"; fi
if grep -qs -i '2.7' "$CHECK"; then PY=$"2.7.so"  ; elif grep -qs -i '3.9' "$CHECK"; then PY=$"3.9.so" ; elif grep -qs -i '3.11' "$CHECK"; then PY=$"3.11.so" ; elif grep -qs -i '3.12' "$CHECK"; then PY=$"3.12.so" ; elif grep -qs -i '3.13' "$CHECK"; then PY=$"3.13.so" ; fi
cp -r /tmp/CHLogoChanger/Files/"start"$ARCHH$PY /tmp/CHLogoChanger;
mv /tmp/CHLogoChanger/"start"$ARCHH$PY /tmp/CHLogoChanger/"start.so"
rm -r /tmp/CHLogoChanger/Files 2> /dev/null
rm -f /tmp/CHLogoChanger.tar.gz
rm -r /usr/lib/enigma2/python/Plugins/Extensions/CHLogoChanger 2> /dev/null
cp -r /tmp/CHLogoChanger /usr/lib/enigma2/python/Plugins/Extensions
rm -r /tmp/CHLogoChanger
echo '*******************************************************'
echo '           SCript BY- BAHAA LINUXCODE\n                '
echo '                      Plugin                           '
echo '              Channel Logo CHanger V1.2                ' 
echo '*******************************************************'
echo '                 Finished & Restart enigma2            '
echo '*******************************************************'
sleep 3
if [ -f /etc/apt/apt.conf ] ; then
STATUS='/var/lib/dpkg/status'
OS='DreamOS'
elif [ -f /etc/opkg/opkg.conf ] ; then
STATUS='/var/lib/opkg/status'
OS='Opensource'
fi
if [ $OS = 'DreamOS' ]; then
systemctl restart enigma2
fi

exit 0
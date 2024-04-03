#!/bin/sh
echo ''
echo '************************************************************'
echo "**                         STARTED                        **"
echo '************************************************************'
echo "**                 Uploaded by: Haitham                   **"
echo "************************************************************"
echo ''
sleep 3s

# Configuration
plugin="multistalkerpro"
version="1.1"
targz_file="$plugin-$version.tar.gz"

arch=$(uname -m)
sleep 1;
if [ "$arch" == "mips" ]; then
case $python in 
2.7.18)
url=' '
package='/var/volatile/tmp/multistalker-pro-1.0-mips-2.7.tar.gz'
;;
3.12.1|3.12.2|3.12.3|3.12.4|3.12.5|3.12.6)
url='https://gitlab.com/hmeng80/extensions/-/raw/main/multistalkerpro-v1.1/py3.12-mips.tar.gz'
package='/var/volatile/tmp/py3.12-mips.tar.gz'
;;
esac

elif [ "$arch" == "armv7l" ]; then
case $python in 
2.7.18)
url=' '
package='/var/volatile/tmp/multistalker-pro-1.0-arm-2.7.tar.gz'
;;
3.9)
url='https://gitlab.com/hmeng80/extensions/-/raw/main/multistalkerpro-v1.1/py3.9-arm-pli9d.tar.gz'
package='/var/volatile/tmp/py3.9-arm-pli9d.tar.gz'
;;
3.11.0|3.11.1|3.11.2|3.11.3|3.11.4|3.11.5|3.11.6)
url=' '
package='/var/volatile/tmp/multistalker-pro-1.0-arm-3.11.tar.gz'
;;
3.12.1|3.12.2|3.12.3|3.12.4|3.12.5|3.12.6)
url='https://gitlab.com/hmeng80/extensions/-/raw/main/multistalkerpro-v1.1/py3.12-arm.tar.gz'
package='/var/volatile/tmp/py3.12-arm.tar.gz'
;;
esac

elif [ "$arch" == "aarch64" ]; then
case $python in
3.12.1|3.12.2|3.12.3|3.12.4|3.12.5|3.12.6)
url='https://gitlab.com/hmeng80/extensions/-/raw/main/multistalkerpro-v1.1/py3.12-aarch64.tar.gz'
package='/var/volatile/tmp/py3.12-aarch64.tar.gz'
;;

*)
echo "> your image python version: $python is not supported"
sleep 3
exit 1
;;
esac


# Determine package manager
if command -v dpkg &> /dev/null; then
package_manager="apt"
status_file="/var/lib/dpkg/status"
uninstall_command="apt-get purge --auto-remove -y"
else
package_manager="opkg"
status_file="/var/lib/opkg/status"
uninstall_command="opkg remove --force-depends"
fi

check_and_remove_package() {

if [ -d /usr/lib/enigma2/python/Plugins/Extensions/MultiStalkerPro ]; then
echo "> removing package old version please wait..."
sleep 3  

rm -rf /usr/lib/enigma2/python/Plugins/Extensions/MultiStalkerPro > /dev/null 2>&1
rm -rf /etc/enigma2/MultiStalkerPro.json > /dev/null 2>&1
rm -rf /usr/lib/enigma2/python/Components/Converter/MultiStalkerAudioInfo* > /dev/null 2>&1
rm -rf /usr/lib/enigma2/python/Components/Converter/MultiStalkerProServicePosition* > /dev/null 2>&1
rm -rf /usr/lib/enigma2/python/Components/Converter/MultiStalkerProServiceResolution* > /dev/null 2>&1
rm -rf /usr/lib/enigma2/python/Components/Renderer/MultiStalkerAudioIcon* > /dev/null 2>&1
rm -rf /usr/lib/enigma2/python/Components/Renderer/MultiStalkerProRunningText* > /dev/null 2>&1
rm -rf /usr/lib/enigma2/python/Components/Renderer/MultiStalkerProStars* > /dev/null 2>&1

package='enigma2-plugin-extensions-multi-stalkerpro'
if grep -q "$package" "$status_file"; then
echo "> Removing existing $package package, please wait..."
$uninstall_command $package
fi
echo "*******************************************"
echo "*             Removed Finished            *"
echo "*            Uploaded By Haitham          *"
echo "*******************************************"
sleep 3
exit 1
else
echo " " 
fi  }
check_and_remove_package

#check and install dependencies
echo "> checking dependencies please wait ..."
sleep 3

# Check python
pyVersion=$(python -c"from sys import version_info; print(version_info[0])")
deps=("enigma2-plugin-systemplugins-serviceapp" "exteplayer3" "gstplayer" "libc6" "uchardet" )

if [ "$pyVersion" = 3 ]; then
deps+=( "python3-core" "python3-cryptography" "python3-fuzzywuzzy" "python3-levenshtein" "python3-rarfile" "python3-six" "python3-sqlite3")
else
deps+=( "python-core" "python-cryptography" "python-fuzzywuzzy" "python-levenshtein" "python-rarfile" "python-six" "python-sqlite3")
fi

left=">>>>"
right="<<<<"
LINE1="---------------------------------------------------------"
LINE2="-------------------------------------------------------------------------------------"

if [ -f /etc/opkg/opkg.conf ]; then
  STATUS='/var/lib/opkg/status'
  OSTYPE='Opensource'
  OPKG='opkg update'
  OPKGINSTAL='opkg install'
elif [ -f /etc/apt/apt.conf ]; then
  STATUS='/var/lib/dpkg/status'
  OSTYPE='DreamOS'
  OPKG='apt-get update'
  OPKGINSTAL='apt-get install -y'
fi

install() {
  if ! grep -qs "Package: $1" "$STATUS"; then
    $OPKG >/dev/null 2>&1
    rm -rf /run/opkg.lock
    echo -e "> Need to install ${left} $1 ${right} please wait..."
    echo "$LINE2"
    sleep 0.8
    echo
    if [ "$OSTYPE" = "Opensource" ]; then
      $OPKGINSTAL "$1"
      sleep 1
      clear
    elif [ "$OSTYPE" = "DreamOS" ]; then
      $OPKGINSTAL "$1" -y
      sleep 1
      clear
    fi
  fi
}

for i in "${deps[@]}"; do
  install "$i"
done

#download & install package
echo "> Downloading $plugin-$version package  please wait ..."
sleep 3
wget -O $temp_dir/$targz_file --no-check-certificate $url
tar -xzf $temp_dir/$targz_file -C /
extract=$?
rm -rf $temp_dir/$targz_file >/dev/null 2>&1


if [ $extract -eq 0 ]; then
echo "> $plugin-$version package installed successfully"
sleep 3
else
echo "> $plugin-$version package installation failed"
sleep 3
fi

fi
exit
    
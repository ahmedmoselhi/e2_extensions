#!/bin/sh
echo ''
echo '************************************************************'
echo "**                         STARTED                        **"
echo '************************************************************'
echo "**                 Uploaded by: Haitham                   **"
echo "**  https://www.tunisia-sat.com/forums/threads/4220254/   **"
echo "************************************************************"
echo ''
sleep 3s

if [ -d /usr/lib/enigma2/python/Plugins/Extensions/MultiStalkerPro ]; then
echo "> removing package please wait..."
sleep 3s 

rm -rf /usr/lib/enigma2/python/Plugins/Extensions/MultiStalkerPro > /dev/null 2>&1
rm -rf /etc/enigma2/MultiStalkerPro.json > /dev/null 2>&1
rm -rf /usr/lib/enigma2/python/Components/Converter/MultiStalkerAudioInfo* > /dev/null 2>&1
rm -rf /usr/lib/enigma2/python/Components/Converter/MultiStalkerProServicePosition* > /dev/null 2>&1
rm -rf /usr/lib/enigma2/python/Components/Converter/MultiStalkerProServiceResolution* > /dev/null 2>&1
rm -rf /usr/lib/enigma2/python/Components/Renderer/MultiStalkerAudioIcon* > /dev/null 2>&1
rm -rf /usr/lib/enigma2/python/Components/Renderer/MultiStalkerProRunningText* > /dev/null 2>&1
rm -rf /usr/lib/enigma2/python/Components/Renderer/MultiStalkerProStars* > /dev/null 2>&1
status='/var/lib/opkg/status'
package='enigma2-plugin-extensions-multistalkerpro'

if grep -q $package $status; then
opkg remove $package > /dev/null 2>&1
fi

echo "*******************************************"
echo "*             Removed Finished            *"
echo "*            Uploaded By Haitham          *"
echo "*******************************************"
sleep 3s

else

# Configuration
plugin="multistalker-pro"
version="1.1"
targz_file="$plugin-$version.tar.gz"
temp_dir="/tmp"

# Determine url 
#check arch armv7l aarch64 mips 7401c0 sh4
arch=$(uname -m)
#check python version
pythonversion=$(python -c "import platform; print(platform.python_version())")
sleep 3s

if [ "$arch" == "aarch64" ]; then
case $pythonversion in 
3.12.0|3.12.1|3.12.2|3.12.3|3.12.4|3.12.5|3.12.6)
#check image name 
if [ -f /usr/lib/enigma2/python/Screens/BpBlue.pyc ]; then
    echo ""
IMAGE=openblackhole
elif [ -r /usr/lib/enigma2/python/Plugins/SystemPlugins/ViX ]; then
    echo ""
IMAGE=openvix
else
echo ""
fi
if [[ "$IMAGE" == "openvix" || "$IMAGE" == "openblackhole" ]]; then
url=https://gitlab.com/hmeng80/extensions/-/raw/main/multistalker-pro/py3.12/multi-stalkerpro-1.1-aarch64-bv.tar.gz
sleep 3
else
url=https://gitlab.com/hmeng80/extensions/-/raw/main/multistalker-pro/py3.12/multi-stalkerpro-1.1-aarch64-bv.tar.gz
sleep 3
fi;;
*)
echo "> your image python version: $python is not supported"
sleep 3
exit 1
;;
esac

elif [ "$arch" == "mips" ]; then
case $pythonversion in 
3.12.0|3.12.1|3.12.2|3.12.3|3.12.4|3.12.5|3.12.6)
#check image name 
if [ -f /usr/lib/enigma2/python/Screens/BpBlue.pyc ]; then
    echo ""
IMAGE=openblackhole
elif [ -r /usr/lib/enigma2/python/Plugins/SystemPlugins/ViX ]; then
    echo ""
IMAGE=openvix
else
echo ""
fi
if [[ "$IMAGE" == "openvix" || "$IMAGE" == "openblackhole" ]]; then
url=https://gitlab.com/hmeng80/extensions/-/raw/main/multistalker-pro/py3.12/multi-stalkerpro-1.1-mips-bv.tar.gz
sleep 3
else
url=https://gitlab.com/hmeng80/extensions/-/raw/main/multistalker-pro/py3.12/multi-stalkerpro-1.1-mips-ape.tar.gz
sleep 3
fi;;
3.9.9)
url=https://gitlab.com/hmeng80/extensions/-/raw/main/multistalker-pro/py3.9.9/multi-stalkerpro-1.1-mips.tar.gz;;
*)
echo "> your image python version: $python is not supported"
sleep 3
exit 1
;;
esac

elif [ "$arch" == "armv7l" ]; then
case $pythonversion in 
3.12.0|3.12.1|3.12.2|3.12.3|3.12.4|3.12.5|3.12.6)
#check image name 
if [ -f /usr/lib/enigma2/python/Screens/BpBlue.pyc ]; then
    echo ""
IMAGE=openblackhole
elif [ -r /usr/lib/enigma2/python/Plugins/SystemPlugins/ViX ]; then
    echo ""
IMAGE=openvix
else
echo ""
fi
if [[ "$IMAGE" == "openvix" || "$IMAGE" == "openblackhole" ]]; then
url=https://gitlab.com/hmeng80/extensions/-/raw/main/multistalker-pro/py3.12/multi-stalkerpro-1.1-arm-bv.tar.gz
sleep 3
else
url=https://gitlab.com/hmeng80/extensions/-/raw/main/multistalker-pro/py3.12/multi-stalkerpro-1.1-arm-ape.tar.gz
sleep 3
fi;;
3.9.9)
url=https://gitlab.com/hmeng80/extensions/-/raw/main/multistalker-pro/py3.9.9/multi-stalkerpro-1.1-arm.tar.gz;;
*)
echo "> your image python version: $python is not supported"
sleep 3
exit 1
;;
esac
fi

#Check and install dependencies
echo "> checking dependencies please wait ..."
sleep 3

#check python version
pythonversion=$(python -c "import platform; print(platform.python_version())")
sleep 3s

deps=( "enigma2-plugin-systemplugins-serviceap" "exteplayer3" "gstplayer" "libc6" "python3-cryptography" "python3-fuzzywuzzy" "python3-levenshtein" "python3-rarfile" "python3-requests" "python3-six" "python3-sqlite3" "uchardet"  )

case $pythonversion in 
3.12.0|3.12.1|3.12.2|3.12.3|3.12.4|3.12.5|3.12.6)
deps+=( "python3-core" );;
3.9.9)
deps+=( "enigma2" "libgcc1" "libpython3.9-1.0" "libstdc++6" );;
*)
echo "> your image python version: $python is not supported"
sleep 3
exit 1
;;
esac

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

#Download & install package
echo "> Downloading $plugin-$version package  please wait ..."
sleep 3
wget -O $temp_dir/$targz_file --no-check-certificate $url
tar -xzf $temp_dir/$targz_file -C /
extract=$?
rm -rf $temp_dir/$targz_file >/dev/null 2>&1

echo ''
if [ $extract -eq 0 ]; then
echo "> $plugin-$version package installed successfully"
sleep 3
echo "> Uploaded By Haitham "
else
echo "> $plugin-$version package installation failed"
sleep 3
fi

fi
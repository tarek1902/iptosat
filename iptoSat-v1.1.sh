#!/bin/sh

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

#config
plugin=IP2SAT
version=1.1
url=https://raw.githubusercontent.com/tarek1902/iptosat/refs/heads/main/iptosat.tar.gz
package=/var/volatile/tmp/$plugin-$version.tar.gz

#download & install
echo "> Downloading $plugin-$version package  please wait ..."
sleep 3s

wget --show-progress -qO $package --no-check-certificate $url
tar -xzf $package -C /
extract=$?
rm -rf $package >/dev/null 2>&1

echo ''
if [ $extract -eq 0 ]; then
echo "#########################################################"
echo "#                 Installation Complete!                #"
echo "#                  Enjoy with plugin!                   #"
echo "#                 hi                   #"
echo "#             Enigma2 restart is required               #"
echo "#        .::UPLOADED BY  >>>>   tarek-hanfy::.          #"
echo "#     https://www.facebook.com      #"
echo "#########################################################"
echo "#                                                       #"
echo "#   >>> Enigma2 has NOT been restarted automatically.  #"
echo "#   >>> Please restart Enigma2 MANUALLY to apply the   #"
echo "#       changes, using one of these methods:           #"
echo "#                                                       #"
echo "#       - From your receiver menu:                     #"
echo "#         Menu > Standby/Restart > Restart GUI         #"
echo "#                                                       #"
echo "#       - Or via Telnet/SSH command:                   #"
echo "#         init 4 && sleep 2 && init 3                  #"
echo "#                                                       #"
echo "#########################################################"
echo ""

else

echo "> $plugin-$version package installation failed"
sleep 3s
fi

exit 0

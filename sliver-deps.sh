#!/usr/bin/env bash

export PATH=/usr/local/bin:$PATH
which brew > /dev/null
if [ $? -ne 0 ]; then
    echo "NO HOMEBREW. Install it from brew.sh"
    exit
    return
fi

echo Sliver needs full access to install the dependencies
echo Enter your Mac login password:
sudo -v

sudo rm -rf dependencies
sudo mkdir dependencies
cd dependencies
sudo mkdir libimobiledevice
cd libimobiledevice

xcode-select --install

echo " "
echo Install the Command Line Tools if prompted.
echo If you see an xcode error ignore it.
echo " "
echo :::: Dependencies for MacOS Mojave, Catalina, Big Sur, Monterey ::::

echo " "
echo NOTE: The code scrolls by very fast. Thats normal.
echo You may see odd errors and warnings. Thats normal.
echo DO NOT intervene. Let it run until completion.
echo " "

read -p "Click Enter to Acknowledge and Continue..."

brew install libusb
brew install libtool
brew install automake
brew install curl
brew reinstall libxml2
echo 'export PATH="/usr/local/opt/libxml2/bin:$PATH"' >> ~/.zshrc
export LDFLAGS="-L/usr/local/opt/libxml2/lib"
export CPPFLAGS="-I/usr/local/opt/libxml2/include"
export PKG_CONFIG_PATH="/usr/local/opt/libxml2/lib/pkgconfig"
brew install gnutls
brew install libgcrypt
brew install pkg-config
brew link pkg-config

brew install hudochenkov/sshpass/sshpass

echo "[*]Installing openssl ..."
brew install openssl

echo "[*]Installing libplist ..."
brew install libplist

echo "[*]Installing libimobiledevice-glue ..."
brew install libimobiledevice-glue

echo "[*]Installing libusbmuxd ..."
brew install libusbmuxd

echo "[*]Installing libimobiledevice ..."
brew install libimobiledevice

echo "[*]Installing patched libideviceactivation by OliTheRepairDude ... "
sudo rm -r -f libideviceactivation
sudo git clone https://github.com/OliTheRepairDude/libideviceactivation.git
cd libideviceactivation
sudo ./autogen.sh
sudo make 
sudo make clean
sudo make install
cd ..

echo "[*]Installing libirecovery ... "
brew install libirecovery

echo "ALL DONE. Everything should be working now."
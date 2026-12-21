#!/bin/sh
set -e

BASE="https://raw.githubusercontent.com/tarekzoka/TiviMateE2/refs/heads/main"
DEB="enigma2-plugin-extensions-freepaneldmos_v1.0_all.deb"

echo

elif command -v dpkg >/dev/null 2>&1; then
    wget -qO "/tmp/$DEB" "$BASE/$DEB"
    dpkg -i "/tmp/$DEB"

else
    echo "Unsupported system: opkg/dpkg not found"
    exit 1
fi

echo "         UPLOADED BY TARK_HANFY    "

killall -9 enigma2

sleep 2;

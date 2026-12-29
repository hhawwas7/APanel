#!/bin/sh
# H2 Skin installer
main() {
    f=/tmp/h2.ipk
    if wget -qO $f https://github.com/hhawwas7/APanel/raw/h2-skin/H2-Skin-0.5.ipk; then
        opkg update
        if opkg install --force-reinstall $f; then
            # weather and bitrate plugins used by the skin
            opkg install enigma2-plugin-extensions-oaweather || echo "H2: weather plugin was not installed"
            opkg install enigma2-plugin-extensions-bitrate || echo "H2: bitrate plugin was not installed"
            echo H2-DONE
        else
            echo H2-FAILED
        fi
    else
        echo "H2-FAILED: download"
    fi
    rm -f $f
}
main

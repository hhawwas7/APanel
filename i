#!/bin/sh
# H2 Skin installer
main() {
    f=/tmp/h2.ipk
    if wget -qO $f https://github.com/hhawwas7/APanel/raw/h2-skin/H2-Skin-0.5.ipk; then
        opkg update
        if opkg install --force-reinstall $f; then echo H2-DONE; else echo H2-FAILED; fi
    else
        echo "H2-FAILED: download"
    fi
    rm -f $f
}
main

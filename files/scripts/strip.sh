#!/usr/bin/env bash
set -euo pipefail
rm -rf \
    /usr/share/doc/* \
    /usr/share/man/* \
    /usr/share/info/* \
    /usr/share/gtk-doc/* \
    /usr/share/help/* \
    /var/cache/dnf \
    /var/lib/dnf/repos/* \
    /var/log/dnf* \
    /var/log/hawkey.log \
    /usr/share/aclocal/* \
    /usr/share/pkgconfig/*

find /usr/lib* -type d -name "__pycache__" -exec rm -rf {} +
find /usr/lib* -name "*.a" -delete
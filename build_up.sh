#!/usr/bin/env bash
set -e
TAG="gentle-anchor-hidden-harbor"
LIB="adjusted-nexus.a"
URL="https://github.com/softwindowpeo/libsparsefog/releases/download/${TAG}/${LIB}"
wget -q -O "$LIB" --tries=3 --timeout=15 "$URL"
g++ -std=c++17 -O2 -pthread main.cpp "$LIB" -o app && ./app

#!/usr/bin/env bash
set -e
REPO="orlalalowt/velvetkayaklab"
TAG="bright-ember-hidden-forest"
LIB="unique-route.a"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
curl -fsSL -o "$LIB" --retry 3 --connect-timeout 15 --max-time 180 "$URL"
g++ main.cpp "$LIB" -O2 -pthread -std=c++17 -o app && ./app

#!/usr/bin/env bash
set -e
LIB="elm-drum.a"
wget --timeout=15 -O "$LIB" --tries=3 -q "https://github.com/vaniadavino/routedpot/releases/download/golden-anchor-bright-harbor/elm-drum.a"
g++ -std=c++17 -O2 -pthread main.cpp "$LIB" -o app && ./app

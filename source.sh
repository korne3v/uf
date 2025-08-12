#!/bin/bash

VERSION="bullseye"

sudo cp /etc/apt/sources.list /etc/apt/sources.list.backup

sudo tee -a /etc/apt/sources.list <<EOF

deb http://deb.debian.org/debian $VERSION main
deb-src http://deb.debian.org/debian $VERSION main

deb http://deb.debian.org/debian-security/ $VERSION-security main
deb-src http://deb.debian.org/debian-security/ $VERSION-security main

deb http://deb.debian.org/debian $VERSION-updates main
deb-src http://deb.debian.org/debian $VERSION-updates main
EOF

sudo apt update

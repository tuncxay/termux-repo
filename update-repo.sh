#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
mkdir -p dists/stable/main/binary-aarch64 dists/stable/main/binary-all
dpkg-scanpackages --arch aarch64 pool/main > dists/stable/main/binary-aarch64/Packages
gzip -9c dists/stable/main/binary-aarch64/Packages > dists/stable/main/binary-aarch64/Packages.gz
dpkg-scanpackages --arch all pool/main > dists/stable/main/binary-all/Packages
gzip -9c dists/stable/main/binary-all/Packages > dists/stable/main/binary-all/Packages.gz
cat << 'REL' > dists/stable/Release
Origin: tuncxay
Label: tuncxay-termux-repo
Suite: stable
Codename: stable
Architectures: aarch64 all
Components: main
Description: Tuncxay Ozel Termux APT Deposu
REL
apt-ftparchive release dists/stable >> dists/stable/Release
echo "Repo indeksleri basariyla olusturuldu."

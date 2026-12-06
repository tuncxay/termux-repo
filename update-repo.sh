#!/data/data/com.termux/files/usr/bin/bash
cd ~/termux-repo

PKG_FILE="dists/stable/main/binary-aarch64/Packages"
> "$PKG_FILE"

for deb in pool/main/*.deb; do
    dpkg-deb -f "$deb" >> "$PKG_FILE"
    echo "Filename: $deb" >> "$PKG_FILE"
    echo "Size: $(wc -c < "$deb" | tr -d ' ')" >> "$PKG_FILE"
    echo "SHA256: $(sha256sum "$deb" | awk '{print $1}')" >> "$PKG_FILE"
    echo "" >> "$PKG_FILE"
done

gzip -k -f "$PKG_FILE"
cp "$PKG_FILE" dists/stable/main/binary-all/Packages
gzip -k -f dists/stable/main/binary-all/Packages

cat << 'REL' > dists/stable/Release
Origin: OzelTermuxRepo
Label: OzelTermuxRepo
Suite: stable
Codename: stable
Architectures: aarch64 all
Components: main
Description: Ozel Termux APT Deposu
Date: $(date -Ru)
SHA256:
 $(sha256sum dists/stable/main/binary-aarch64/Packages | awk '{print $1}') $(wc -c < dists/stable/main/binary-aarch64/Packages | tr -d ' ') main/binary-aarch64/Packages
 $(sha256sum dists/stable/main/binary-aarch64/Packages.gz | awk '{print $1}') $(wc -c < dists/stable/main/binary-aarch64/Packages.gz | tr -d ' ') main/binary-aarch64/Packages.gz
REL

echo "Depo indeksleri basariyla olusturuldu!"

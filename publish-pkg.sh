#!/data/data/com.termux/files/usr/bin/bash
set -e

cp ~/downloads/termux-packages-master/output/*.deb ~/termux-repo/pool/main/
~/termux-repo/update-repo.sh

cd ~/termux-repo
git add .
git commit -m "Paket deposu guncellendi: $(date '+%Y-%m-%d %H:%M')" || echo "Degisiklik yok"
git push origin main

echo "Yeni paketler GitHub Pages uzerinden yayina alindi!"

#!/bin/bash
# jps için dağıtım paketleri üretir: .deb ve .tar.gz (statik ikili; her dağıtımda çalışır).
# Kullanım: package-dist.sh <deb-mimari> <tar-mimari> <ikili> <sürüm> <çıktı-dizini>
#   örnek: package-dist.sh amd64 x86_64 target/release/jps 0.9.0 release
set -euo pipefail
[ $# -eq 5 ] || { sed -n '2,4p' "$0"; exit 2; }
DEBARCH=$1; TARARCH=$2; BIN=$(readlink -f "$3"); VER=$4
mkdir -p "$5"; OUT=$(readlink -f "$5")
HERE=$(cd "$(dirname "$0")/.." && pwd)
PUB=$(tr -d '[:space:]' < "$HERE/signing.pub")
FPR=$(python3 -c "import hashlib,sys;print(hashlib.sha256(bytes.fromhex(sys.argv[1])).hexdigest()[:16])" "$PUB")
W=$(mktemp -d); trap 'rm -rf "$W"' EXIT

# ───────── .deb ─────────
D="$W/deb"
mkdir -p "$D/DEBIAN" "$D/usr/bin" "$D/usr/share/man/man1" "$D/usr/share/doc/jubatus-forge" "$D/etc/jps/trusted"
install -m755 "$BIN" "$D/usr/bin/jps"
gzip -9n -c "$HERE/docs/jps.1" > "$D/usr/share/man/man1/jps.1.gz"
install -m644 "$HERE/README.md" "$D/usr/share/doc/jubatus-forge/README.md"
install -m644 "$HERE/LICENSE" "$D/usr/share/doc/jubatus-forge/copyright"
printf '%s' "$PUB" > "$D/etc/jps/trusted/$FPR.pub"
chmod 644 "$D/etc/jps/trusted/$FPR.pub"
SIZE=$(du -sk --exclude=DEBIAN "$D" | cut -f1)
cat > "$D/DEBIAN/control" <<CTL
Package: jubatus-forge
Version: $VER
Section: admin
Priority: optional
Architecture: $DEBARCH
Installed-Size: $SIZE
Maintainer: Jubatus Forge <packages@jubatus.local>
Homepage: https://github.com/xyronixstudios-coder/Jubatus-Packages
Description: Jubatus Forge - distribution-independent package manager
 jps installs signed .jps packages (static binaries and data) on any Linux
 distribution. Every package and repository index is verified with Ed25519
 signatures. Messages follow the system language (Turkish, English).
CTL
cat > "$D/DEBIAN/postinst" <<'POST'
#!/bin/sh
set -e
if [ "$1" = configure ] && [ -x /usr/bin/jps ]; then
  /usr/bin/jps desktop-install --system >/dev/null 2>&1 || true
fi
exit 0
POST
cat > "$D/DEBIAN/prerm" <<'PRE'
#!/bin/sh
set -e
if [ "$1" = remove ] && [ -x /usr/bin/jps ]; then
  /usr/bin/jps desktop-remove --system >/dev/null 2>&1 || true
fi
exit 0
PRE
chmod 755 "$D/DEBIAN/postinst" "$D/DEBIAN/prerm"
dpkg-deb --root-owner-group -Zxz --build "$D" "$OUT/jubatus-forge_${VER}_${DEBARCH}.deb" >/dev/null
echo "✔ $OUT/jubatus-forge_${VER}_${DEBARCH}.deb"

# ───────── .tar.gz ─────────
NAME="jps-${VER}-linux-${TARARCH}"
T="$W/$NAME"
mkdir -p "$T/bin" "$T/share/man/man1" "$T/share/doc/jps" "$T/share/jps"
install -m755 "$BIN" "$T/bin/jps"
install -m644 "$HERE/docs/jps.1" "$T/share/man/man1/jps.1"
install -m644 "$HERE/README.md" "$HERE/LICENSE" "$T/share/doc/jps/"
printf '%s' "$PUB" > "$T/share/jps/signing.pub"
cat > "$T/install.sh" <<'INST'
#!/bin/sh
# Kullanım: sudo ./install.sh [ÖNEK]   (varsayılan önek: /usr/local)
set -eu
PREFIX=${1:-/usr/local}
D=$(cd "$(dirname "$0")" && pwd)
install -Dm755 "$D/bin/jps" "$PREFIX/bin/jps"
install -Dm644 "$D/share/man/man1/jps.1" "$PREFIX/share/man/man1/jps.1"
"$PREFIX/bin/jps" trust "$D/share/jps/signing.pub" --system || true
"$PREFIX/bin/jps" desktop-install --system || true
echo "✔ jps kuruldu / installed: $PREFIX/bin/jps"
echo "  sudo jps update && jps search editor"
INST
cat > "$T/uninstall.sh" <<'UNINST'
#!/bin/sh
# Kullanım: sudo ./uninstall.sh [ÖNEK]
set -eu
PREFIX=${1:-/usr/local}
"$PREFIX/bin/jps" desktop-remove --system 2>/dev/null || true
rm -f "$PREFIX/bin/jps" "$PREFIX/share/man/man1/jps.1"
echo "✔ jps kaldırıldı / removed (kurulu paketler /var/lib/jps altında kaldı)"
UNINST
chmod 755 "$T/install.sh" "$T/uninstall.sh"
tar --owner=0 --group=0 --numeric-owner -czf "$OUT/$NAME.tar.gz" -C "$W" "$NAME"
echo "✔ $OUT/$NAME.tar.gz"

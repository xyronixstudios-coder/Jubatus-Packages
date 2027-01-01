#!/bin/bash
# Yayın öncesi doğrulama. Buradan geçmeyen paket indeksten ve havuzdan DÜŞER; yayınlanan sayılar yalnızca doğrulananları sayar.
# Her indeks satırı için:
#   1. havuz dosyası var; boyut ve SHA-256 indeksle aynı
#   2. imza geçerli ve güvenilir anahtarla atılmış; manifest/bölüm sağlama toplamları doğru; paket açılabiliyor
#   3. ELF dosyaları: doğru CPU mimarisi ve STATİK (PT_INTERP yok); 'all' paketinde ELF olamaz
#   4. bağımlılıkların hepsi indekste var (aynı mimari veya all)
#   5. iki paket aynı dosyayı sahiplenmez (çakışmada alfabetik ilk kalır)
#   6. çalıştırma denemesi: bin/ altındaki ilk 5 dosya '--version' ile başlatılır (segfault/çalıştırılamadı = hata)
# Kullanım: verify-repo.sh <dist-dizini> <jps-64> [<jps-32>]      (dist/index imzasız, dist/pool/ dolu olmalı)
set -uo pipefail
export LC_ALL=C JPS_LANG=tr
[ $# -ge 2 ] || { sed -n '2,10p' "$0"; exit 2; }
DIST=$(readlink -f "$1"); J=$(readlink -f "$2")
J32=""; if [ -n "${3:-}" ] && [ -x "$3" ]; then J32=$(readlink -f "$3"); fi
ROOT=$(cd "$(dirname "$0")/.." && pwd)
W=$(mktemp -d); trap 'rm -rf "$W"' EXIT
export HOME="$W/home"; mkdir -p "$HOME" "$W/run"
"$J" trust "$ROOT/signing.pub" >/dev/null 2>&1 || { echo "HATA: imza anahtarı güvenilir yapılamadı"; exit 1; }
: > "$W/fail.tsv"; : > "$W/files.tsv"
can32=0
if [ -n "$J32" ] && "$J32" --version >/dev/null 2>&1; then can32=1; fi
echo "çalıştırma denemesi: amd64=evet i386=$([ $can32 = 1 ] && echo evet || echo hayır)"

awk -F'\t' -v OFS='\t' '{ if ($7=="") $7="-"; print }' "$DIST/index" > "$W/index.norm"
awk -F'\t' '{print $1 " " $3}' "$W/index.norm" | sort -u > "$W/have.txt"
TAB=$(printf '\t')
total=$(wc -l < "$W/index.norm" | tr -d ' '); n=0
fail() { printf '%s\t%s\t%s\n' "$name" "$arch" "$1" >> "$W/fail.tsv"; }
want_machine() { case "$1" in amd64) echo "Advanced Micro Devices X86-64" ;; i386) echo "Intel 80386" ;; esac; }

while IFS="$TAB" read -r name ver arch size sha file deps desc flag; do
  n=$((n+1))
  if [ $((n % 100)) -eq 0 ]; then echo "  … $n/$total"; fi
  f="$DIST/pool/$(basename "$file")"
  [ -f "$f" ] || { fail "havuz dosyası yok"; continue; }
  [ "$(wc -c < "$f" | tr -d ' ')" = "$size" ] || { fail "boyut indeksle uyuşmuyor"; continue; }
  [ "$(sha256sum "$f" | cut -d' ' -f1)" = "$sha" ] || { fail "sha256 indeksle uyuşmuyor"; continue; }
  info=$("$J" info "$f" 2>&1) || { fail "info başarısız"; continue; }
  case "$info" in *"geçerli ve GÜVENİLİR"*) ;; *) fail "imza geçersiz veya güvenilir değil"; continue ;; esac
  d="$W/x"; rm -rf "$d"; mkdir -p "$d"
  "$J" extract "$f" "$d" >/dev/null 2>&1 || { fail "açılamadı"; continue; }
  "$J" contents "$f" 2>/dev/null | awk -v n="$name" -v a="$arch" '($1=="dosya"||$1=="bağ"){ sub(/^[^ ]+ +/, ""); printf "%s\t%s\t%s\n", $0, n, a }' >> "$W/files.tsv"

  bad=""
  for dep in ${deps//,/ }; do
    [ "$dep" = "-" ] && continue
    if [ "$arch" = all ]; then
      if ! { grep -qxF "$dep all" "$W/have.txt" || { grep -qxF "$dep amd64" "$W/have.txt" && grep -qxF "$dep i386" "$W/have.txt"; }; }; then bad="bağımlılık yok: $dep"; break; fi
    else
      if ! { grep -qxF "$dep $arch" "$W/have.txt" || grep -qxF "$dep all" "$W/have.txt"; }; then bad="bağımlılık yok: $dep"; break; fi
    fi
  done
  [ -z "$bad" ] || { fail "$bad"; continue; }

  while IFS= read -r x; do
    case "$(head -c4 "$x" 2>/dev/null | od -An -tx1 | tr -d ' \n')" in 7f454c46) ;; *) continue ;; esac
    if [ "$arch" = all ]; then bad="mimariden bağımsız pakette ELF var: ${x#$d/}"; break; fi
    if readelf -lW "$x" 2>/dev/null | grep -q INTERP; then bad="dinamik bağlı (statik değil): ${x#$d/}"; break; fi
    m=$(readelf -hW "$x" 2>/dev/null | sed -n 's/^ *Machine: *//p')
    [ "$m" = "$(want_machine "$arch")" ] || { bad="yanlış CPU mimarisi ($m): ${x#$d/}"; break; }
  done < <(find "$d" -type f \( -perm /111 -o -path '*/bin/*' -o -path '*/sbin/*' -o -path '*/lib/*' -o -name '*.so*' \) 2>/dev/null)
  [ -z "$bad" ] || { fail "$bad"; continue; }

  if [ "$arch" = amd64 ] || { [ "$arch" = i386 ] && [ $can32 = 1 ]; }; then
    cnt=0
    while IFS= read -r x; do
      [ "$cnt" -ge 5 ] && break
      cnt=$((cnt+1))
      ( cd "$W/run" && env -i PATH=/usr/bin:/bin HOME="$W/run" TERM=dumb timeout 5 "$x" --version </dev/null >/dev/null 2>&1 ); rc=$?
      case $rc in 126|139) bad="başlamıyor (çıkış $rc): ${x#$d/}"; break ;; esac
    done < <(find "$d" -type f -perm /111 \( -path '*/bin/*' -o -path '*/sbin/*' \) 2>/dev/null | sort)
    [ -z "$bad" ] || { fail "$bad"; continue; }
  fi
done < "$W/index.norm"

echo "── çakışma ve bağımlılık zinciri, indeksin yeniden yazılması"
python3 - "$DIST" "$W" <<'PY' || { echo "HATA: doğrulama sistematik olarak başarısız; yayın durduruluyor"; exit 1; }
import collections, os, sys
dist, w = sys.argv[1], sys.argv[2]
rows = [l.rstrip("\n").split("\t") for l in open(os.path.join(dist, "index"), encoding="utf-8") if l.strip()]
present = {(r[0], r[2]) for r in rows}
dead = {}
for l in open(os.path.join(w, "fail.tsv"), encoding="utf-8"):
    nm, a, why = l.rstrip("\n").split("\t", 2)
    dead[(nm, a)] = why
own = collections.defaultdict(set)
for l in open(os.path.join(w, "files.tsv"), encoding="utf-8"):
    parts = l.rstrip("\n").split("\t")
    if len(parts) != 3:
        continue
    path, nm, a = parts
    if (nm, a) in dead:
        continue
    for h in (("amd64", "i386") if a == "all" else (a,)):
        own[(h, path)].add((nm, a))
for (h, path), s in sorted(own.items()):
    names = sorted({nm for nm, _ in s})
    if len(names) > 1:
        for nm, a in sorted(s):
            if nm != names[0] and (nm, a) not in dead:
                dead[(nm, a)] = f"dosya çakışması: /{path} ({names[0]} ile)"

def ok(nm, a):
    return (nm, a) in present and (nm, a) not in dead

def sat(dep, a):
    if a == "all":
        return ok(dep, "all") or (ok(dep, "amd64") and ok(dep, "i386"))
    return ok(dep, a) or ok(dep, "all")

changed = True
while changed:
    changed = False
    for r in rows:
        nm, a, deps = r[0], r[2], r[6]
        if (nm, a) in dead or deps in ("", "-"):
            continue
        for dep in deps.split(","):
            if dep and not sat(dep, a):
                dead[(nm, a)] = f"bağımlılık elendi: {dep}"
                changed = True
                break

if rows and len(dead) > 0.4 * len(rows):
    print(f"{len(dead)}/{len(rows)} satır elendi; bu sistematik bir hata. İlk nedenler:")
    for (nm, a), why in sorted(dead.items())[:15]:
        print(f"  {nm} ({a}): {why}")
    sys.exit(3)

keep = [r for r in rows if (r[0], r[2]) not in dead]
with open(os.path.join(dist, "index"), "w", encoding="utf-8") as f:
    f.write("\n".join("\t".join(r) for r in keep) + "\n")
for r in rows:
    if (r[0], r[2]) in dead:
        try:
            os.remove(os.path.join(dist, "pool", os.path.basename(r[5])))
        except OSError:
            pass
with open(os.path.join(dist, "verify-failed.txt"), "w", encoding="utf-8") as f:
    for (nm, a), why in sorted(dead.items()):
        f.write(f"{nm} ({a}): {why}\n")
a64 = sum(1 for r in keep if len(r) > 8 and r[8] == "top" and r[2] in ("amd64", "all"))
a32 = sum(1 for r in keep if len(r) > 8 and r[8] == "top" and r[2] in ("i386", "all"))
with open(os.path.join(dist, "STATS.txt"), "w", encoding="utf-8") as f:
    f.write(f"amd64={a64}\ni386={a32}\n")
print(f"doğrulanan satır: {len(keep)}/{len(rows)}; elenen: {len(dead)}")
print(f"amd64={a64} i386={a32} toplam={a64 + a32}")
PY
echo "── elenenlerin nedenleri (özet)"
sed 's/^[^:]*: //' "$DIST/verify-failed.txt" | cut -c1-40 | sort | uniq -c | sort -rn | head -n 12

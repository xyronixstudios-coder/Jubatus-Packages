#!/usr/bin/env python3
"""Yayınlanan indeksten PACKAGES.md ve README.md içindeki paket listesini üretir.
Kullanım: gen-docs.py [--index DOSYA|URL] [--md PACKAGES.md] [--readme README.md] [--no-readme]"""
import argparse
import os
import re
import sys
import time
import urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DEFAULT_INDEX = "https://raw.githubusercontent.com/xyronixstudios-coder/Jubatus-Packages/repo/index"
START, END = "<!-- PACKAGES:START -->", "<!-- PACKAGES:END -->"
ORDER = ["Jubatus tools", "C tools", "GNU tools", "Rust tools", "Go tools", "Fonts (Nerd Fonts)",
         "Zsh plugins and themes", "Tmux plugins", "Vim plugins", "Neovim plugins",
         "Shell and developer scripts", "Fish plugins", "Bash plugins", "Terminal and desktop themes",
         "Developer scripts and tools", "Other"]


def p(*a):
    return os.path.join(ROOT, *a)


def tokens(path):
    try:
        text = open(path, encoding="utf-8").read()
    except OSError:
        return []
    out = []
    for line in text.splitlines():
        out += line.split("#", 1)[0].split()
    return out


def lines(path):
    try:
        return [l.rstrip("\n") for l in open(path, encoding="utf-8")
                if l.strip() and not l.lstrip().startswith("#")]
    except OSError:
        return []


def go_name(mod):
    m = mod.split("@")[0].rstrip("/")
    b = m.rsplit("/", 1)[-1]
    if re.fullmatch(r"v\d+.*", b):
        m = m.rsplit("/", 1)[0]
        b = m.rsplit("/", 1)[-1]
    return b.lower().replace("_", "-")


def build_categories():
    cat = {}

    def put(names, c):
        for n in names:
            cat.setdefault(n, c)

    real = p("real")
    put((sorted(os.listdir(real)) if os.path.isdir(real) else []) + ["jubatus-forge"], "Jubatus tools")
    put(lines(p("recipes", "order.list")), "C tools")
    put([l.split("|")[0] for l in lines(p("recipes", "catalog", "gnu.list"))], "GNU tools")
    put([(t.split("=", 1)[0] if "=" in t else t.lower().replace("_", "-"))
         for t in tokens(p("recipes", "catalog", "cargo.list"))], "Rust tools")
    put([(t.split("=", 1)[0] if "=" in t else go_name(t))
         for t in tokens(p("recipes", "catalog", "go.list"))], "Go tools")
    for l in lines(p("recipes", "catalog", "snap.list")):
        f = l.split("|")
        dest = f[2] if len(f) > 2 else ""
        if "zsh" in dest:
            c = "Zsh plugins and themes"
        elif "tmux" in dest:
            c = "Tmux plugins"
        elif "nvim" in dest:
            c = "Neovim plugins"
        elif "vim" in dest:
            c = "Vim plugins"
        else:
            c = "Shell and developer scripts"
        cat.setdefault(f[0], c)
    return cat


def category(cat, name):
    if name.startswith("nerd-font-"):
        return "Fonts (Nerd Fonts)"
    return cat.get(name, "Other")


def read_index(src):
    if re.match(r"https?://", src):
        req = urllib.request.Request(src, headers={"User-Agent": "jubatus-gen-docs"})
        last = None
        for i in range(4):
            try:
                return urllib.request.urlopen(req, timeout=60).read().decode("utf-8")
            except Exception as e:  # ağ hatası: yeniden dene
                last = e
                time.sleep(2 * (i + 1))
        sys.exit(f"indeks indirilemedi: {last}")
    return open(src, encoding="utf-8").read()


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--index", default=DEFAULT_INDEX)
    ap.add_argument("--md", default=p("PACKAGES.md"))
    ap.add_argument("--readme", default=p("README.md"))
    ap.add_argument("--no-readme", action="store_true")
    ap.add_argument("--categories", default=None)
    a = ap.parse_args()

    pk = {}
    for line in read_index(a.index).splitlines():
        f = line.split("\t")
        if len(f) < 8:
            continue
        e = pk.setdefault(f[0], {"arch": set(), "ver": f[1], "desc": f[7], "size": 0})
        e["arch"].add(f[2])
        e["ver"] = f[1]
        e["desc"] = f[7]
        try:
            e["size"] += int(f[3])
        except ValueError:
            pass
    if not pk:
        sys.exit("indeks boş veya okunamadı")

    n64 = sum(1 for e in pk.values() if e["arch"] & {"amd64", "all"})
    n32 = sum(1 for e in pk.values() if e["arch"] & {"i386", "all"})
    cat = build_categories()
    if a.categories is None and a.index.startswith("http"):
        a.categories = a.index.rsplit("/", 1)[0] + "/categories.tsv"
    if a.categories:
        try:
            for l in read_index(a.categories).splitlines():
                f = l.split("\t")
                if len(f) == 2:
                    cat[f[0]] = f[1]
        except Exception as e:
            print("uyarı: kategori dosyası okunamadı:", e)
    groups = {}
    for name, e in pk.items():
        groups.setdefault(category(cat, name), []).append(name)

    md = ["# Package list", "",
          f"**{n64}** packages for amd64, **{n32}** for i386 ({len(pk)} unique names; "
          "architecture-independent packages count for both).", "",
          "Install any of them with `sudo jps install <name>`.", "",
          "Every listed package passed the release checks: valid signature, intact contents, correct CPU "
          "architecture, statically linked binaries that start, no file conflicts with other packages.", ""]
    for c in ORDER:
        names = sorted(groups.get(c, []))
        if not names:
            continue
        md += [f"## {c} ({len(names)})", "", "| Package | Version | Arch | Description |", "|---|---|---|---|"]
        for n in names:
            e = pk[n]
            arch = "all" if "all" in e["arch"] else "/".join(sorted(e["arch"]))
            desc = e["desc"].replace("|", "\\|")
            md.append(f"| `{n}` | {e['ver']} | {arch} | {desc} |")
        md.append("")
    open(a.md, "w", encoding="utf-8").write("\n".join(md))
    print(f"✔ {a.md} ({len(pk)} paket adı)")

    if a.no_readme:
        return
    block = [START,
             f"**{n64} packages for amd64, {n32} for i386.** Versions and descriptions: [PACKAGES.md](PACKAGES.md). Every listed package passed the release checks (signature, contents, CPU architecture, static linking, start-up, no file conflicts).", ""]
    for c in ORDER:
        names = sorted(groups.get(c, []))
        if names:
            block.append(f"**{c} ({len(names)})**: " + ", ".join(f"`{n}`" for n in names))
            block.append("")
    block.append(END)
    s = open(a.readme, encoding="utf-8").read()
    if START not in s or END not in s:
        sys.exit("README.md içinde PACKAGES işaretçileri yok")
    s = re.sub(re.escape(START) + r".*?" + re.escape(END), lambda m: "\n".join(block), s, flags=re.S)
    open(a.readme, "w", encoding="utf-8").write(s)
    print(f"✔ {a.readme} güncellendi")


main()

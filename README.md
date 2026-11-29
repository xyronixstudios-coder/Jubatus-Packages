# Jubatus Forge (`jps`)

**A distribution-independent package manager and package format.** Packages are signed `.jps` files holding
static binaries or plain data, installed under `/usr/local`. They do not depend on `dpkg`, `rpm`, `apt`, or the
distribution's libc, so the same package works on Debian, Ubuntu, Fedora, Arch, Alpine, openSUSE and others
(amd64 and i386).

*Türkçe özet: `jps`, her Linux dağıtımında çalışan, imzalı ve statik paketler kuran bir paket yöneticisidir. Mesajlar sistem diline göre
Türkçe veya İngilizce görünür.*

## Install

```sh
curl -fsSL https://raw.githubusercontent.com/xyronixstudios-coder/Jubatus-Packages/repo/install.sh | sh
```

The installer picks `jps-64` or `jps-32`, verifies its Ed25519 signature with `openssl`, and trusts the repository key.
Other options, from the [Releases](https://github.com/xyronixstudios-coder/Jubatus-Packages/releases) page:

- **Debian / Ubuntu**: `sudo dpkg -i jubatus-forge_<version>_amd64.deb` (or `_i386.deb`)
- **Any distribution**: extract `jps-<version>-linux-x86_64.tar.gz` (or `i686`), then `sudo ./install.sh`
- Every release file has a `.sig`; check with `sha256sum -c SHA256SUMS` or `jps verify-file <file>`.

## Usage

```sh
sudo jps update                 # refresh the package index (signature is verified)
jps search editor
sudo jps install ripgrep tmux   # dependencies are resolved automatically
sudo jps upgrade
sudo jps remove tmux && sudo jps autoremove
jps check                       # verify installed files against their checksums
jps hold tmux                   # keep a package at its current version
sudo jps repo add mine https://example.com/repo   # extra repository (its key becomes trusted)
sudo jps self-update
```

## Languages

Messages follow the system language: `LC_ALL`, `LC_MESSAGES` or `LANG`. Turkish and English are built in;
any other language falls back to English. Force one with `JPS_LANG=en jps ...`.
To add a language, copy `forge/locales/en.po`, translate the second line of each pair, and register it in `forge/src/i18n.rs`.

## Packages

<!-- PACKAGES:START -->
**457 packages for amd64, 449 for i386.** Versions and descriptions: [PACKAGES.md](PACKAGES.md).

**Jubatus tools (5)**: `jubatus-backup`, `jubatus-cleanup`, `jubatus-forge`, `jubatus-netcheck`, `jubatus-sysinfo`

**C tools (8)**: `busybox`, `bzip2`, `htop`, `jq`, `nano`, `ncurses`, `tmux`, `xz`

**GNU tools (25)**: `bash`, `bison`, `cflow`, `coreutils`, `cpio`, `cppi`, `datamash`, `ddrescue`, `diffutils`, `ed`, `findutils`, `gawk`, `gperf`, `grep`, `gzip`, `hello`, `m4`, `make`, `mtools`, `patch`, `sed`, `tar`, `time`, `units`, `wdiff`

**Rust tools (155)**: `angle-grinder`, `asciinema`, `ast-grep`, `b3sum`, `bacon`, `bandwhich`, `bat`, `bingrep`, `binsider`, `bore-cli`, `bottom`, `broot`, `bunyan`, `cargo-audit`, `cargo-binstall`, `cargo-bloat`, `cargo-deny`, `cargo-edit`, `cargo-expand`, `cargo-generate`, `cargo-license`, `cargo-machete`, `cargo-make`, `cargo-nextest`, `cargo-release`, `cargo-show-asm`, `cargo-sort`, `cargo-watch`, `cbindgen`, `choose`, `cocogitto`, `convco`, `cowsay`, `cpc`, `csview`, `csvlens`, `delta`, `difftastic`, `dirstat-rs`, `diskonaut`, `dprint`, `dtool`, `dua`, `dust`, `dysk`, `erdtree`, `eza`, `fastmod`, `fclones`, `fd`, `felix`, `fend`, `flamegraph`, `fnm`, `fselect`, `genact`, `gex`, `git-absorb`, `git-branchless`, `git-cliff`, `gitu`, `gitui`, `gping`, `grex`, `hck`, `hexyl`, `htmlq`, `hwatch`, `hyperfine`, `inferno`, `jaq`, `jj-cli`, `joshuto`, `just`, `kalker`, `kondo`, `lazyjj`, `lemmeknow`, `lfs`, `lolcrab`, `lsd`, `lychee`, `macchina`, `mask`, `mcfly`, `mdbook`, `mdbook-mermaid`, `mdbook-toc`, `miniserve`, `mprocs`, `navi`, `nomino`, `numbat-cli`, `oha`, `onefetch`, `oxipng`, `oxker`, `pastel`, `pdu`, `pipes-rs`, `presenterm`, `procs`, `pueue`, `qrrs`, `rage`, `repgrep`, `ripgrep`, `ripgrep-all`, `ripsecrets`, `rm-improved`, `rnr`, `rsign2`, `ruplacer`, `rustfilt`, `rustscan`, `rusty-rain`, `samply`, `sccache`, `sd`, `shellharden`, `skim`, `starship`, `static-web-server`, `stylua`, `systemctl-tui`, `tabiew`, `tailspin`, `taplo`, `tealdeer`, `tidy-viewer`, `tokei`, `tokio-console`, `toml-cli`, `topgrade`, `trashy`, `tre-command`, `tree-sitter-cli`, `trippy`, `trunk`, `ttyper`, `typos`, `uu-diffutils`, `uutils`, `viddy`, `viu`, `vivid`, `wasm-bindgen-cli`, `wasm-pack`, `watchexec`, `xan`, `xh`, `xplr`, `xsv`, `zenith`, `zoxide`

**Go tools (95)**: `act`, `actionlint`, `age`, `air`, `bed`, `blackbox-exporter`, `bombardier`, `buf`, `caddy`, `cheat`, `chisel`, `cosign`, `crane`, `croc`, `curlie`, `dasel`, `direnv`, `dive`, `dlv`, `doggo`, `duf`, `fm`, `freeze`, `fx`, `fzf`, `gdu`, `gh`, `ghq`, `git-lfs`, `glow`, `gofumpt`, `goimports`, `gojq`, `goose`, `gopass`, `gopls`, `gops`, `goreman`, `gosec`, `gotestsum`, `gotop`, `gron`, `grype`, `gum`, `gup`, `hey`, `hivemind`, `httpstat`, `jid`, `jira`, `kind`, `ko`, `kopia`, `kubectx`, `kubens`, `kustomize`, `lazydocker`, `lazygit`, `lazysql`, `lego`, `lf`, `mage`, `mc`, `mkcert`, `mlr`, `mods`, `nebula`, `nebula-cert`, `node-exporter`, `oras`, `peco`, `pet`, `popeye`, `protoc-gen-go`, `rclone`, `restic`, `scc`, `shfmt`, `slides`, `soft`, `sqlc`, `staticcheck`, `step`, `stern`, `syft`, `task`, `terraform-docs`, `terragrunt`, `tflint`, `vegeta`, `vhs`, `walk`, `webhook`, `yamlfmt`, `yq`

**Fonts (Nerd Fonts) (61)**: `nerd-font-0xproto`, `nerd-font-3270`, `nerd-font-agave`, `nerd-font-anonymouspro`, `nerd-font-arimo`, `nerd-font-aurulentsansmono`, `nerd-font-bigblueterminal`, `nerd-font-bitstreamverasansmono`, `nerd-font-cascadiacode`, `nerd-font-cascadiamono`, `nerd-font-codenewroman`, `nerd-font-comicshannsmono`, `nerd-font-commitmono`, `nerd-font-cousine`, `nerd-font-d2coding`, `nerd-font-daddytimemono`, `nerd-font-dejavusansmono`, `nerd-font-departuremono`, `nerd-font-droidsansmono`, `nerd-font-envycoder`, `nerd-font-fantasquesansmono`, `nerd-font-firacode`, `nerd-font-firamono`, `nerd-font-geistmono`, `nerd-font-go-mono`, `nerd-font-gohu`, `nerd-font-hack`, `nerd-font-hasklig`, `nerd-font-heavydata`, `nerd-font-hermit`, `nerd-font-ia-writer`, `nerd-font-ibmplexmono`, `nerd-font-inconsolata`, `nerd-font-inconsolatago`, `nerd-font-inconsolatalgc`, `nerd-font-intelonemono`, `nerd-font-jetbrainsmono`, `nerd-font-lekton`, `nerd-font-liberationmono`, `nerd-font-lilex`, `nerd-font-martianmono`, `nerd-font-meslo`, `nerd-font-monofur`, `nerd-font-monoid`, `nerd-font-mononoki`, `nerd-font-nerdfontssymbolsonly`, `nerd-font-opendyslexic`, `nerd-font-overpass`, `nerd-font-profont`, `nerd-font-proggyclean`, `nerd-font-recursive`, `nerd-font-robotomono`, `nerd-font-sharetechmono`, `nerd-font-sourcecodepro`, `nerd-font-spacemono`, `nerd-font-terminus`, `nerd-font-tinos`, `nerd-font-ubuntu`, `nerd-font-ubuntumono`, `nerd-font-ubuntusans`, `nerd-font-victormono`

**Zsh plugins and themes (16)**: `fast-syntax-highlighting`, `forgit`, `fzf-tab`, `powerlevel10k`, `pure-prompt`, `spaceship-prompt`, `zsh-autopair`, `zsh-autosuggestions`, `zsh-bd`, `zsh-completions`, `zsh-defer`, `zsh-history-substring-search`, `zsh-syntax-highlighting`, `zsh-vi-mode`, `zsh-you-should-use`, `zsh-z`

**Tmux plugins (15)**: `tmux-catppuccin`, `tmux-continuum`, `tmux-copycat`, `tmux-dracula`, `tmux-fzf`, `tmux-open`, `tmux-pain-control`, `tmux-power`, `tmux-prefix-highlight`, `tmux-resurrect`, `tmux-sensible`, `tmux-sessionist`, `tmux-tokyo-night`, `tmux-tpm`, `tmux-yank`

**Vim plugins (39)**: `ale`, `ctrlp-vim`, `goyo-vim`, `indentline`, `limelight-vim`, `nerdcommenter`, `rust-vim`, `tagbar`, `undotree`, `vim-abolish`, `vim-airline`, `vim-airline-themes`, `vim-better-whitespace`, `vim-catppuccin`, `vim-commentary`, `vim-dracula`, `vim-easy-align`, `vim-eunuch`, `vim-fugitive`, `vim-fzf`, `vim-gitgutter`, `vim-go`, `vim-gruvbox`, `vim-lightline`, `vim-markdown`, `vim-nerdtree`, `vim-plug`, `vim-polyglot`, `vim-repeat`, `vim-sensible`, `vim-signify`, `vim-slime`, `vim-startify`, `vim-surround`, `vim-test`, `vim-unimpaired`, `vim-vinegar`, `vim-visual-multi`, `vim-which-key`

**Neovim plugins (20)**: `catppuccin-nvim`, `conform-nvim`, `diffview-nvim`, `gitsigns-nvim`, `kickstart-nvim`, `lazy-nvim`, `lualine-nvim`, `neogit`, `nvim-autopairs`, `nvim-cmp`, `nvim-lspconfig`, `nvim-tree-lua`, `nvim-treesitter`, `oil-nvim`, `plenary-nvim`, `telescope-nvim`, `toggleterm-nvim`, `tokyonight-nvim`, `trouble-nvim`, `which-key-nvim`

**Shell and developer scripts (21)**: `asdf`, `base16-shell`, `bash-git-prompt`, `bash-it`, `bats-core`, `cheatsheets`, `diff-so-fancy`, `fzf-git`, `git-extras`, `goenv`, `liquidprompt`, `nodenv`, `nvm`, `ohmybash`, `ohmyzsh`, `pfetch`, `pyenv`, `rbenv`, `ruby-build`, `screenfetch`, `tfenv`

<!-- PACKAGES:END -->

## How it works

- **Format**: a `.jps` file is a container of sections (`control`, `manifest`, `data`, scripts, `icon`, `signature`, ...)
  with a SHA-256 per section, zstd-compressed data and an Ed25519 signature over all sections.
- **Repository**: `index` (signed, `index.sig`), packages served from GitHub Releases. Several repositories can be
  configured (`/etc/jps/repo.d/*.list`); on a name collision the first repository wins.
- **Safety**: files not owned by jps are never overwritten, edited `/etc` files are kept on upgrade, paths are checked
  against traversal, scripts run only from signed packages. System users and systemd services can be declared by a package.
- **Build**: recipes in `recipes/` are built into static musl binaries by `scripts/forge/` (Alpine, GitHub Actions),
  packed and signed by `scripts/build-all.sh`. New Rust or Go tools are one line in `recipes/catalog/cargo.list` / `go.list`.

## Repository layout

`forge/` jps source · `recipes/` package recipes · `scripts/forge/` recipe builder · `scripts/build-all.sh` packer ·
`scripts/package-dist.sh` builds the `.deb` / `.tar.gz` of jps · `scripts/gen-docs.py` regenerates the package list ·
`real/` Jubatus's own tools · `legacy/` old Debian importer · `docs/jps.1` man page.

## Trust

Repository signing key fingerprint: `79894bcffcff7bfe` (compare with the output of `jps repo list`).

## License

MIT, see [LICENSE](LICENSE).

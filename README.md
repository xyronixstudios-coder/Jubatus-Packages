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
**859 packages for amd64, 853 for i386.** Versions and descriptions: [PACKAGES.md](PACKAGES.md). Every listed package passed the release checks (signature, contents, CPU architecture, static linking, start-up, no file conflicts).

**Jubatus tools (5)**: `jubatus-backup`, `jubatus-cleanup`, `jubatus-forge`, `jubatus-netcheck`, `jubatus-sysinfo`

**C tools (7)**: `busybox`, `bzip2`, `htop`, `jq`, `nano`, `ncurses`, `tmux`

**GNU tools (23)**: `bash`, `bison`, `cflow`, `coreutils`, `cpio`, `cppi`, `datamash`, `diffutils`, `findutils`, `gawk`, `gperf`, `grep`, `gzip`, `hello`, `m4`, `make`, `mtools`, `patch`, `sed`, `tar`, `time`, `units`, `wdiff`

**Rust tools (212)**: `amber`, `angle-grinder`, `asciinema`, `ast-grep`, `b3sum`, `bacon`, `bandwhich`, `basic-http-server`, `bat`, `bingrep`, `binsider`, `bkt`, `bore-cli`, `bottom`, `broot`, `bunyan`, `cargo-audit`, `cargo-binstall`, `cargo-bloat`, `cargo-cache`, `cargo-chef`, `cargo-deadlinks`, `cargo-deny`, `cargo-diet`, `cargo-edit`, `cargo-expand`, `cargo-fuzz`, `cargo-generate`, `cargo-hack`, `cargo-insta`, `cargo-license`, `cargo-llvm-lines`, `cargo-machete`, `cargo-make`, `cargo-modules`, `cargo-msrv`, `cargo-mutants`, `cargo-nextest`, `cargo-readme`, `cargo-release`, `cargo-show-asm`, `cargo-sort`, `cargo-sweep`, `cargo-vet`, `cargo-watch`, `cargo-zigbuild`, `cavif`, `cbindgen`, `choose`, `cocogitto`, `committed`, `convco`, `cowsay`, `cpc`, `csview`, `csvlens`, `czkawka-cli`, `delta`, `difftastic`, `dirstat-rs`, `diskonaut`, `diskus`, `dprint`, `drill`, `dtool`, `dua`, `dufs`, `dust`, `dysk`, `erdtree`, `eva`, `eza`, `fastmod`, `fclones`, `fd`, `felix`, `fend`, `flamegraph`, `fnm`, `fortune-kind`, `fselect`, `genact`, `gex`, `git-absorb`, `git-branchless`, `git-cliff`, `git-interactive-rebase-tool`, `gitu`, `gitui`, `gping`, `grex`, `hck`, `heh`, `hexyl`, `htmlq`, `hwatch`, `hyperfine`, `impala`, `inferno`, `jaq`, `jj-cli`, `jnv`, `joshuto`, `jql`, `just`, `kalker`, `kibi`, `kondo`, `lazyjj`, `lemmeknow`, `lfs`, `licensor`, `loc`, `lolcrab`, `lsd`, `lychee`, `macchina`, `mask`, `mcfly`, `mdbook`, `mdbook-admonish`, `mdbook-epub`, `mdbook-katex`, `mdbook-mermaid`, `mdbook-plantuml`, `mdbook-toc`, `miniserve`, `mprocs`, `navi`, `nomino`, `nu`, `numbat-cli`, `oha`, `onefetch`, `oxipng`, `oxker`, `pastel`, `pdu`, `pipes-rs`, `presenterm`, `procs`, `pueue`, `qrrs`, `rage`, `rargs`, `rav1e`, `rbw`, `release-plz`, `repgrep`, `resvg`, `ripgrep`, `ripgrep-all`, `ripsecrets`, `rm-improved`, `rnr`, `rsclock`, `rsign2`, `ruplacer`, `rust-parallel`, `rustfilt`, `rustic-rs`, `rustscan`, `rusty-rain`, `samply`, `sccache`, `sd`, `shellharden`, `simple-http-server`, `skim`, `starship`, `static-web-server`, `stylua`, `systemctl-tui`, `systeroid`, `tabiew`, `tailspin`, `taplo`, `tealdeer`, `teehee`, `teip`, `tidy-viewer`, `tokei`, `tokio-console`, `toml-cli`, `topgrade`, `topiary-cli`, `trashy`, `tre-command`, `tree-sitter-cli`, `trippy`, `trunk`, `tte`, `ttyper`, `twiggy`, `typos`, `uu-diffutils`, `uutils`, `viddy`, `viu`, `vivid`, `wasm-bindgen-cli`, `wasm-pack`, `wasm-tools`, `wasmtime-cli`, `watchexec`, `xan`, `xh`, `xplr`, `xsv`, `yazi-cli`, `zenith`, `zoxide`

**Go tools (139)**: `act`, `actionlint`, `age`, `air`, `amtool`, `bbolt`, `bed`, `blackbox-exporter`, `bluetuith`, `bombardier`, `buf`, `caddy`, `cfssl`, `cfssljson`, `cheat`, `chisel`, `conftest`, `cosign`, `crane`, `croc`, `curlie`, `dasel`, `dbmate`, `direnv`, `dive`, `dlv`, `doggo`, `duf`, `eget`, `errcheck`, `evans`, `fm`, `freeze`, `fzf`, `gh`, `ghq`, `git-lfs`, `glow`, `gofumpt`, `goimports`, `gojq`, `gomodifytags`, `goose`, `gopass`, `gopls`, `gops`, `gore`, `goreman`, `gosec`, `gotests`, `gotestsum`, `gotop`, `gron`, `grpcurl`, `grype`, `gum`, `gup`, `headscale`, `hey`, `hivemind`, `httpstat`, `impl`, `jid`, `jira`, `kail`, `kind`, `ko`, `kopia`, `krew`, `kube-score`, `kubecolor`, `kubeconform`, `kubectx`, `kubelogin`, `kubens`, `kustomize`, `lazydocker`, `lazygit`, `lazysql`, `lefthook`, `lego`, `lf`, `mage`, `mc`, `misspell`, `mkcert`, `mlr`, `mockery`, `mockgen`, `mods`, `mysqld-exporter`, `nebula`, `nebula-cert`, `nfpm`, `node-exporter`, `oapi-codegen`, `oras`, `peco`, `pet`, `pop`, `popeye`, `protoc-gen-go`, `protolint`, `pup`, `pushgateway`, `rclone`, `redis-exporter`, `restic`, `revive`, `scc`, `sesh`, `shfmt`, `skate`, `slides`, `soft`, `sops`, `sql-migrate`, `sqlc`, `staticcheck`, `statsd-exporter`, `step`, `stern`, `swag`, `syft`, `tailscale`, `tailscaled`, `task`, `termshark`, `terraform-docs`, `terragrunt`, `tflint`, `vegeta`, `vhs`, `walk`, `webhook`, `xcaddy`, `yaegi`, `yamlfmt`, `yq`

**Fonts (Nerd Fonts) (61)**: `nerd-font-0xproto`, `nerd-font-3270`, `nerd-font-agave`, `nerd-font-anonymouspro`, `nerd-font-arimo`, `nerd-font-aurulentsansmono`, `nerd-font-bigblueterminal`, `nerd-font-bitstreamverasansmono`, `nerd-font-cascadiacode`, `nerd-font-cascadiamono`, `nerd-font-codenewroman`, `nerd-font-comicshannsmono`, `nerd-font-commitmono`, `nerd-font-cousine`, `nerd-font-d2coding`, `nerd-font-daddytimemono`, `nerd-font-dejavusansmono`, `nerd-font-departuremono`, `nerd-font-droidsansmono`, `nerd-font-envycoder`, `nerd-font-fantasquesansmono`, `nerd-font-firacode`, `nerd-font-firamono`, `nerd-font-geistmono`, `nerd-font-go-mono`, `nerd-font-gohu`, `nerd-font-hack`, `nerd-font-hasklig`, `nerd-font-heavydata`, `nerd-font-hermit`, `nerd-font-ia-writer`, `nerd-font-ibmplexmono`, `nerd-font-inconsolata`, `nerd-font-inconsolatago`, `nerd-font-inconsolatalgc`, `nerd-font-intelonemono`, `nerd-font-jetbrainsmono`, `nerd-font-lekton`, `nerd-font-liberationmono`, `nerd-font-lilex`, `nerd-font-martianmono`, `nerd-font-meslo`, `nerd-font-monofur`, `nerd-font-monoid`, `nerd-font-mononoki`, `nerd-font-nerdfontssymbolsonly`, `nerd-font-opendyslexic`, `nerd-font-overpass`, `nerd-font-profont`, `nerd-font-proggyclean`, `nerd-font-recursive`, `nerd-font-robotomono`, `nerd-font-sharetechmono`, `nerd-font-sourcecodepro`, `nerd-font-spacemono`, `nerd-font-terminus`, `nerd-font-tinos`, `nerd-font-ubuntu`, `nerd-font-ubuntumono`, `nerd-font-ubuntusans`, `nerd-font-victormono`

**Zsh plugins and themes (40)**: `fast-syntax-highlighting`, `forgit`, `fzf-tab`, `powerlevel10k`, `pure-prompt`, `spaceship-prompt`, `zsh-agkozak-zsh-prompt`, `zsh-agnoster-zsh-theme`, `zsh-alias-tips`, `zsh-alien`, `zsh-antidote`, `zsh-antigen`, `zsh-auto-notify`, `zsh-autocomplete`, `zsh-autopair`, `zsh-autosuggestions`, `zsh-bd`, `zsh-bullet-train-zsh`, `zsh-colored-man-pages`, `zsh-completions`, `zsh-defer`, `zsh-enhancd`, `zsh-evalcache`, `zsh-fz`, `zsh-fzf-zsh-plugin`, `zsh-geometry`, `zsh-history-search-multi-word`, `zsh-history-substring-search`, `zsh-lambda-mod-zsh-theme`, `zsh-nvm`, `zsh-per-directory-history`, `zsh-prezto`, `zsh-sudo`, `zsh-syntax-highlighting`, `zsh-typewritten`, `zsh-vi-mode`, `zsh-you-should-use`, `zsh-z`, `zsh-zinit`, `zsh-zplug`

**Tmux plugins (28)**: `tmux-battery`, `tmux-catppuccin`, `tmux-continuum`, `tmux-copycat`, `tmux-cpu`, `tmux-dracula`, `tmux-example-plugin`, `tmux-fpp`, `tmux-fzf`, `tmux-fzf-url`, `tmux-jump`, `tmux-logging`, `tmux-online-status`, `tmux-open`, `tmux-pain-control`, `tmux-plugin-sysstat`, `tmux-power`, `tmux-prefix-highlight`, `tmux-resurrect`, `tmux-sensible`, `tmux-sessionist`, `tmux-sidebar`, `tmux-tilish`, `tmux-tokyo-night`, `tmux-tpm`, `tmux-urlview`, `tmux-vim-tmux-navigator`, `tmux-yank`

**Vim plugins (117)**: `ale`, `ctrlp-vim`, `goyo-vim`, `indentline`, `limelight-vim`, `nerdcommenter`, `rust-vim`, `tagbar`, `undotree`, `vim-abolish`, `vim-airline`, `vim-airline-themes`, `vim-apathy`, `vim-apprentice`, `vim-asyncomplete`, `vim-auto-pairs`, `vim-ayu`, `vim-base16`, `vim-better-whitespace`, `vim-catppuccin`, `vim-characterize`, `vim-closetag`, `vim-colors-solarized`, `vim-commentary`, `vim-css-color`, `vim-css3-syntax`, `vim-ctrlsf`, `vim-dadbod`, `vim-delimitmate`, `vim-devicons`, `vim-dispatch`, `vim-dracula`, `vim-easy-align`, `vim-easymotion`, `vim-edge`, `vim-emmet`, `vim-endwise`, `vim-eunuch`, `vim-everforest`, `vim-far`, `vim-ferret`, `vim-fugitive`, `vim-fzf`, `vim-git`, `vim-gitgutter`, `vim-go`, `vim-grepper`, `vim-gruvbox`, `vim-gruvbox-material`, `vim-gruvbox8`, `vim-gutentags`, `vim-hybrid`, `vim-iceberg`, `vim-indent-guides`, `vim-javascript`, `vim-jdaddy`, `vim-jedi`, `vim-jellybeans`, `vim-json`, `vim-jsx-pretty`, `vim-lightline`, `vim-lsp`, `vim-lsp-settings`, `vim-markdown`, `vim-material`, `vim-molokai`, `vim-moonfly-colors`, `vim-mundo`, `vim-nerdtree`, `vim-nightfly-colors`, `vim-nord`, `vim-obsession`, `vim-oceanic-next`, `vim-one`, `vim-onedark`, `vim-onehalf`, `vim-papercolor-theme`, `vim-peekaboo`, `vim-plug`, `vim-polyglot`, `vim-projectionist`, `vim-python-pep8-indent`, `vim-python-syntax`, `vim-ragtag`, `vim-repeat`, `vim-rhubarb`, `vim-rooter`, `vim-rsi`, `vim-ruby`, `vim-scriptease`, `vim-sensible`, `vim-seoul256`, `vim-signify`, `vim-slash`, `vim-sleuth`, `vim-slime`, `vim-sneak`, `vim-snippets`, `vim-sonokai`, `vim-speeddating`, `vim-startify`, `vim-surround`, `vim-tabular`, `vim-tbone`, `vim-terraform`, `vim-test`, `vim-toml`, `vim-typescript`, `vim-ultisnips`, `vim-unimpaired`, `vim-vimtex`, `vim-vimwiki`, `vim-vinegar`, `vim-visual-multi`, `vim-which-key`, `vim-yaml`, `vim-zenburn`

**Neovim plugins (101)**: `catppuccin-nvim`, `conform-nvim`, `diffview-nvim`, `gitsigns-nvim`, `kickstart-nvim`, `lazy-nvim`, `lualine-nvim`, `neogit`, `nvim-aerial`, `nvim-alpha`, `nvim-astronvim`, `nvim-autopairs`, `nvim-barbecue`, `nvim-bqf`, `nvim-bufferline`, `nvim-cmp`, `nvim-cmp-buffer`, `nvim-cmp-cmdline`, `nvim-cmp-luasnip`, `nvim-cmp-nvim-lsp`, `nvim-cmp-path`, `nvim-cmp-vsnip`, `nvim-colorizer-lua`, `nvim-comment`, `nvim-crates`, `nvim-dap`, `nvim-dap-ui`, `nvim-dashboard`, `nvim-dracula`, `nvim-dressing`, `nvim-edgy`, `nvim-fidget`, `nvim-flash`, `nvim-friendly-snippets`, `nvim-github-nvim-theme`, `nvim-go`, `nvim-gruvbox`, `nvim-harpoon`, `nvim-illuminate`, `nvim-indent-blankline`, `nvim-kanagawa`, `nvim-lazydev`, `nvim-lazygit`, `nvim-lazyvim`, `nvim-lazyvim-starter`, `nvim-leap`, `nvim-lsp-signature`, `nvim-lsp-status`, `nvim-lspconfig`, `nvim-lspkind`, `nvim-lspsaga`, `nvim-mason`, `nvim-mason-lspconfig`, `nvim-matchup`, `nvim-material`, `nvim-mini`, `nvim-navic`, `nvim-neo-tree`, `nvim-neodev`, `nvim-neotest`, `nvim-nightfox`, `nvim-noice`, `nvim-none-ls`, `nvim-nord`, `nvim-notify`, `nvim-nui`, `nvim-nvchad`, `nvim-onedark`, `nvim-onedarkpro`, `nvim-oxocarbon`, `nvim-persistence`, `nvim-popup`, `nvim-project`, `nvim-promise-async`, `nvim-rose-pine`, `nvim-rustaceanvim`, `nvim-sandwich`, `nvim-snacks`, `nvim-spectre`, `nvim-surround`, `nvim-telescope-file-browser`, `nvim-telescope-ui-select`, `nvim-todo-comments`, `nvim-tree-lua`, `nvim-treesitter`, `nvim-treesitter-context`, `nvim-treesitter-textobjects`, `nvim-ts-autotag`, `nvim-ts-context-commentstring`, `nvim-twilight`, `nvim-ufo`, `nvim-vim-vsnip`, `nvim-web-devicons`, `nvim-zen-mode`, `oil-nvim`, `plenary-nvim`, `telescope-nvim`, `toggleterm-nvim`, `tokyonight-nvim`, `trouble-nvim`, `which-key-nvim`

**Shell and developer scripts (21)**: `asdf`, `base16-shell`, `bash-git-prompt`, `bash-it`, `bats-core`, `cheatsheets`, `diff-so-fancy`, `fzf-git`, `git-extras`, `goenv`, `liquidprompt`, `nodenv`, `nvm`, `ohmybash`, `ohmyzsh`, `pfetch`, `pyenv`, `rbenv`, `ruby-build`, `screenfetch`, `tfenv`

**Fish plugins (12)**: `fish-abbreviation-tips`, `fish-autopair`, `fish-bass`, `fish-done`, `fish-fisher`, `fish-fzf`, `fish-nvm`, `fish-oh-my-fish`, `fish-pisces`, `fish-puffer`, `fish-tide`, `fish-z`

**Bash plugins (8)**: `bash-anyenv`, `bash-bats-assert`, `bash-bats-file`, `bash-bats-support`, `bash-complete-alias`, `bash-completion`, `bash-jenv`, `bash-preexec`

**Terminal and desktop themes (77)**: `alacritty-theme`, `catppuccin-alacritty`, `catppuccin-bat`, `catppuccin-bottom`, `catppuccin-btop`, `catppuccin-cava`, `catppuccin-delta`, `catppuccin-dunst`, `catppuccin-emacs`, `catppuccin-fish`, `catppuccin-foot`, `catppuccin-fzf`, `catppuccin-ghostty`, `catppuccin-gnome-terminal`, `catppuccin-grub`, `catppuccin-helix`, `catppuccin-hyprland`, `catppuccin-i3`, `catppuccin-k9s`, `catppuccin-kitty`, `catppuccin-konsole`, `catppuccin-lazygit`, `catppuccin-mako`, `catppuccin-micro`, `catppuccin-mpv`, `catppuccin-plymouth`, `catppuccin-polybar`, `catppuccin-rofi`, `catppuccin-starship`, `catppuccin-sway`, `catppuccin-terminator`, `catppuccin-tilix`, `catppuccin-waybar`, `catppuccin-wezterm`, `catppuccin-xresources`, `catppuccin-yazi`, `catppuccin-zellij`, `catppuccin-zsh-syntax-highlighting`, `dexpota-kitty-themes`, `dracula-alacritty`, `dracula-fish`, `dracula-foot`, `dracula-fzf`, `dracula-i3`, `dracula-kitty`, `dracula-konsole`, `dracula-lazygit`, `dracula-polybar`, `dracula-rofi`, `dracula-starship`, `dracula-terminator`, `dracula-tilix`, `dracula-wezterm`, `dracula-xresources`, `dracula-zsh-syntax-highlighting`, `gogh-co-gogh`, `morhetz-gruvbox-contrib`, `nordtheme-alacritty`, `nordtheme-dircolors`, `nordtheme-gnome-terminal`, `nordtheme-konsole`, `nordtheme-tilix`, `nordtheme-xresources`, `rose-pine-alacritty`, `rose-pine-btop`, `rose-pine-foot`, `rose-pine-fzf`, `rose-pine-ghostty`, `rose-pine-i3`, `rose-pine-kitty`, `rose-pine-lazygit`, `rose-pine-polybar`, `rose-pine-rofi`, `rose-pine-starship`, `rose-pine-tmux`, `rose-pine-waybar`, `tinted-theming-schemes`

**Developer scripts and tools (15)**: `autojump`, `fasd`, `fff`, `git-secrets`, `neofetch`, `node-build`, `pash`, `pure-sh-bible`, `pyenv-virtualenv`, `rupa-z`, `sdkman-cli`, `shellspec`, `shunit2`, `tj-n`, `z-lua`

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

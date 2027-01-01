# Package list

**859** packages for amd64, **853** for i386 (866 unique names; architecture-independent packages count for both).

Install any of them with `sudo jps install <name>`.

Every listed package passed the release checks: valid signature, intact contents, correct CPU architecture, statically linked binaries that start, no file conflicts with other packages.

## Jubatus tools (5)

| Package | Version | Arch | Description |
|---|---|---|---|
| `jubatus-backup` | 1.0.0 | all | Backs up a directory as tar.gz with a checksum and verifies it |
| `jubatus-cleanup` | 1.0.0 | all | Safe system cleanup (previews first, --apply deletes) |
| `jubatus-forge` | 0.9.0 | amd64/i386 | Jubatus Forge - distro-independent .jps package manager |
| `jubatus-netcheck` | 1.0.0 | all | Checks gateway, internet, DNS and HTTPS connectivity step by step |
| `jubatus-sysinfo` | 1.0.0 | all | Shows a summary of system, CPU, memory, disk and network |

## C tools (7)

| Package | Version | Arch | Description |
|---|---|---|---|
| `busybox` | 1.36.1 | amd64/i386 | BusyBox: hundreds of core utilities in one static binary (run as 'busybox ls') |
| `bzip2` | 1.0.8 | amd64/i386 | bzip2 compression tools |
| `htop` | 3.3.0 | amd64/i386 | Interactive process viewer |
| `jq` | 1.7.1 | amd64/i386 | Command-line JSON processor |
| `nano` | 8.2 | amd64/i386 | GNU nano text editor |
| `ncurses` | 6.5 | amd64/i386 | Terminal library: terminfo database, tput, clear, infocmp, tic |
| `tmux` | 3.5a | amd64/i386 | Terminal multiplexer |

## GNU tools (23)

| Package | Version | Arch | Description |
|---|---|---|---|
| `bash` | 5.3 | amd64/i386 | GNU bash shell |
| `bison` | 3.8.2 | amd64/i386 | GNU bison parser generator |
| `cflow` | 1.8 | amd64/i386 | C call graph generator |
| `coreutils` | 9.13 | amd64/i386 | GNU core utilities, g-prefixed (gls, gcp, gdate...) |
| `cpio` | 2.15 | amd64/i386 | cpio archiver |
| `cppi` | 1.18 | amd64/i386 | C preprocessor indentation checker |
| `datamash` | 1.9 | amd64/i386 | Command-line statistics tool |
| `diffutils` | 3.12 | amd64/i386 | GNU diff tools (gdiff) |
| `findutils` | 4.11.0 | amd64/i386 | GNU find and xargs (gfind, gxargs) |
| `gawk` | 5.4.2 | amd64/i386 | GNU awk |
| `gperf` | 3.3 | amd64/i386 | GNU gperf: perfect hash function generator |
| `grep` | 3.12 | amd64/i386 | GNU grep (ggrep) |
| `gzip` | 1.15 | amd64/i386 | GNU gzip (ggzip) |
| `hello` | 2.12.3 | amd64/i386 | GNU hello |
| `m4` | 1.4.21 | amd64/i386 | GNU m4 macro processor |
| `make` | 4.4.1 | amd64/i386 | GNU make (gmake) |
| `mtools` | 4.0.51 | amd64/i386 | MS-DOS disk tools |
| `patch` | 2.8.1 | amd64/i386 | GNU patch (gpatch) |
| `sed` | 4.10 | amd64/i386 | GNU sed (gsed) |
| `tar` | 1.35 | amd64/i386 | GNU tar (gtar) |
| `time` | 1.10 | amd64/i386 | GNU time: measures command run time and resources |
| `units` | 2.27 | amd64/i386 | Unit converter |
| `wdiff` | 1.2.3 | amd64/i386 | Word-based diff |

## Rust tools (212)

| Package | Version | Arch | Description |
|---|---|---|---|
| `amber` | 0.6.1 | amd64/i386 | A code search and replace tool |
| `angle-grinder` | 0.19.5 | amd64 | CLI App to slice and dice logfiles |
| `asciinema` | 3.2.0 | amd64/i386 | Terminal session recorder, streamer, and player |
| `ast-grep` | 0.51.4 | amd64/i386 | Search and Rewrite code at large scale using precise AST pattern |
| `b3sum` | 1.8.9 | amd64/i386 | a command line implementation of the BLAKE3 hash function |
| `bacon` | 3.27.0 | amd64/i386 | background rust compiler |
| `bandwhich` | 0.23.1 | amd64/i386 | Display current network utilization by process, connection and remote IP/hostname |
| `basic-http-server` | 0.11.0 | amd64/i386 | A simple static HTTP file server, for learning and local development |
| `bat` | 0.27.0 | amd64/i386 | A cat(1) clone with wings. |
| `bingrep` | 0.12.1 | amd64/i386 | Cross-platform binary parser and colorizer |
| `binsider` | 0.3.2 | amd64 | Analyze ELF binaries like a boss |
| `bkt` | 0.8.2 | amd64/i386 | CLI and Rust library for caching subprocess invocations |
| `bore-cli` | 0.6.0 | amd64/i386 | A modern, simple TCP tunnel in Rust that exposes local ports to a remote server, bypassing standard NAT connection firewalls. |
| `bottom` | 0.16.1 | amd64/i386 | A customizable cross-platform graphical process/system monitor for the terminal. Supports Linux, macOS, and Windows. |
| `broot` | 1.64.0 | amd64/i386 | File browser and launcher |
| `bunyan` | 0.1.11 | amd64/i386 | A CLI to pretty print structured logs. A Rust port of the original JavaScript bunyan CLI. |
| `cargo-audit` | 0.23.0 | amd64/i386 | Audit Cargo.lock for crates with security vulnerabilities |
| `cargo-binstall` | 1.31.0 | amd64/i386 | Binary installation for rust projects |
| `cargo-bloat` | 0.12.1 | amd64/i386 | Find out what takes most of the space in your executable. |
| `cargo-cache` | 0.8.3 | amd64/i386 | Manage cargo cache ($CARGO_HOME or ~/.cargo/), show sizes and remove directories selectively |
| `cargo-chef` | 0.1.79 | amd64/i386 | A cargo sub-command to build project dependencies for optimal Docker layer caching. |
| `cargo-deadlinks` | 0.8.1 | amd64/i386 | Cargo subcommand for checking your documentation for broken links |
| `cargo-deny` | 0.22.3 | amd64/i386 | Cargo plugin to help you manage large dependency graphs |
| `cargo-diet` | 1.5.1 | amd64/i386 | Make your crate lean by computing size-optimal include directives for Cargo manifests |
| `cargo-edit` | 0.13.14 | amd64/i386 | Cargo commands for modifying a `Cargo.toml` file.. |
| `cargo-expand` | 1.0.132 | amd64/i386 | Wrapper around rustc -Zunpretty=expanded. Shows the result of macro expansion and #[derive] expansion. |
| `cargo-fuzz` | 0.13.2 | amd64/i386 | A `cargo` subcommand for fuzzing with `libFuzzer`! Easy to use! |
| `cargo-generate` | 0.26.1 | amd64/i386 | cargo, make me a project |
| `cargo-hack` | 0.6.48 | amd64/i386 | Cargo subcommand to provide various options useful for testing and continuous integration. |
| `cargo-insta` | 1.49.0 | amd64/i386 | A review tool for the insta snapshot testing library for Rust |
| `cargo-license` | 0.7.0 | amd64/i386 | Cargo subcommand to see license of dependencies |
| `cargo-llvm-lines` | 0.4.48 | amd64/i386 | Count the number of lines of LLVM IR across all instantiations of a generic function. |
| `cargo-machete` | 0.10.1 | amd64/i386 | Find unused dependencies with this one weird trick! |
| `cargo-make` | 0.39.0 | amd64/i386 | Rust task runner and build tool. |
| `cargo-modules` | 0.28.0 | amd64/i386 | A cargo plugin for showing a tree-like overview of a crate's modules. |
| `cargo-msrv` | 0.19.6 | amd64/i386 | Find your minimum supported Rust version (MSRV)! |
| `cargo-mutants` | 27.1.0 | amd64 | Inject bugs and see if your tests catch them |
| `cargo-nextest` | 0.9.155 | amd64/i386 | A next-generation test runner for Rust. |
| `cargo-readme` | 3.4.2 | amd64/i386 | A cargo subcommand to generate README.md content from doc comments |
| `cargo-release` | 1.1.7 | amd64/i386 | Cargo subcommand for you to smooth your release process. |
| `cargo-show-asm` | 0.2.65 | amd64/i386 | A cargo subcommand that displays the generated assembly of Rust source code. |
| `cargo-sort` | 2.1.5 | amd64/i386 | Check if tables and items in a .toml file are lexically sorted |
| `cargo-sweep` | 0.8.0 | amd64/i386 | A tool for cleaning unused build files created by Cargo |
| `cargo-vet` | 0.10.5 | amd64/i386 | Supply-chain security for Rust |
| `cargo-watch` | 8.5.3 | amd64/i386 | Watches over your Cargo project’s source |
| `cargo-zigbuild` | 0.25.1 | amd64/i386 | Compile Cargo project with zig as linker |
| `cavif` | 1.8.0 | i386 | Encodes images in AVIF format (image2avif converter) using a pure-Rust encoder. |
| `cbindgen` | 0.29.4 | amd64/i386 | A tool for generating C bindings to Rust code. |
| `choose` | 1.3.7 | amd64/i386 | A human-friendly and fast alternative to cut and (sometimes) awk |
| `cocogitto` | 7.0.0 | amd64/i386 | Cocogitto is a set of cli tools for the conventional commit and semver specifications. |
| `committed` | 1.1.12 | amd64/i386 | Nitpicking commit history since beabf39 |
| `convco` | 0.7.2 | i386 | Conventional commit tools |
| `cowsay` | 0.14.0 | amd64/i386 | cowsay is a program that generates ASCII art pictures of a cow with a message. |
| `cpc` | 5.1.0 | amd64/i386 | evaluates math expressions, with support for units and conversion between units |
| `csview` | 1.3.4 | amd64/i386 | A high performance csv viewer with cjk/emoji support. |
| `csvlens` | 0.15.1 | amd64/i386 | Command line csv viewer |
| `czkawka-cli` | 12.0.2 | amd64/i386 | CLI frontend of Czkawka |
| `delta` | 0.26.3 | amd64/i386 | A syntax-highlighting pager for git |
| `difftastic` | 0.72.0 | amd64 | A structural diff that understands syntax. |
| `dirstat-rs` | 0.3.7 | amd64/i386 | A disk usage cli similar to windirstat |
| `diskonaut` | 0.11.0 | amd64/i386 | Terminal disk space visual navigator |
| `diskus` | 0.9.0 | amd64/i386 | A minimal, fast alternative to 'du -sh'. |
| `dprint` | 0.67.2 | amd64/i386 | Binary for dprint code formatter—a pluggable and configurable code formatting platform. |
| `drill` | 0.9.1 | amd64/i386 | Drill is a HTTP load testing application written in Rust inspired by Ansible syntax |
| `dtool` | 0.17.0 | amd64/i386 | A command-line tool collection to assist development |
| `dua` | 3.2.0 | amd64/i386 | A tool to conveniently learn about the disk usage of directories, fast! |
| `dufs` | 0.49.0 | amd64/i386 | Dufs is a distinctive utility file server |
| `dust` | 1.2.8 | amd64/i386 | A more intuitive version of du |
| `dysk` | 3.8.2 | amd64/i386 | give information on mounted filesystems |
| `erdtree` | 3.1.2 | amd64/i386 | erdtree (erd) is a cross-platform, multi-threaded, and general purpose filesystem and disk usage utility that is aware of .gitignore and hidden file rules. |
| `eva` | 0.3.1 | amd64/i386 | Calculator REPL similar to bc(1) |
| `eza` | 0.23.5 | amd64/i386 | A modern replacement for ls |
| `fastmod` | 0.4.4 | amd64/i386 | Fast, partial replacement for codemod (find/replace tool for programmers) |
| `fclones` | 0.35.0 | amd64/i386 | Finds and removes duplicate files |
| `fd` | 10.5.2 | amd64/i386 | fd is a simple, fast and user-friendly alternative to find. |
| `felix` | 2.16.1 | amd64/i386 | tui file manager with vim-like key mapping |
| `fend` | 1.5.9 | amd64/i386 | Arbitrary-precision unit-aware calculator |
| `flamegraph` | 0.6.15 | amd64/i386 | A simple cargo subcommand for generating flamegraphs, using inferno under the hood |
| `fnm` | 1.39.0 | amd64/i386 | Fast and simple Node.js version manager |
| `fortune-kind` | 0.1.13 | amd64/i386 | Fortune, but kind-a better |
| `fselect` | 0.10.5 | amd64/i386 | Find files with SQL-like queries |
| `genact` | 1.6.0 | amd64/i386 | A nonsense activity generator |
| `gex` | 0.6.8 | amd64/i386 | Git workflow improvement CLI tool inspired by Magit |
| `git-absorb` | 0.9.0 | amd64/i386 | git commit --fixup, but automatic |
| `git-branchless` | 0.11.1 | amd64/i386 | Branchless workflow for Git |
| `git-cliff` | 2.14.2 | amd64/i386 | A highly customizable changelog generator ⛰️ |
| `git-interactive-rebase-tool` | 2.4.1 | amd64/i386 | Full feature terminal based sequence editor for git interactive rebase. |
| `gitu` | 0.44.0 | amd64/i386 | A git client inspired by Magit |
| `gitui` | 0.28.1 | amd64/i386 | blazing fast terminal-ui for git |
| `gping` | 1.21.0 | amd64/i386 | Ping, but with a graph. |
| `grex` | 1.4.6 | amd64/i386 | grex generates regular expressions from user-provided test cases. |
| `hck` | 0.11.6 | i386 | A sharp cut(1) clone. |
| `heh` | 0.6.3 | amd64/i386 | A cross-platform terminal UI used for modifying file data in hex or ASCII. |
| `hexyl` | 0.17.0 | amd64/i386 | A command-line hex viewer |
| `htmlq` | 0.4.0 | amd64/i386 | Like jq, but for HTML. |
| `hwatch` | 0.4.2 | amd64/i386 | A modern alternative to the watch command, records the differences in execution results and can check this differences at after. |
| `hyperfine` | 2.0.0 | amd64/i386 | A command-line benchmarking tool |
| `impala` | 0.8.1 | amd64/i386 | TUI for managing wifi |
| `inferno` | 0.12.8 | amd64/i386 | Rust port of the FlameGraph performance profiling tool suite |
| `jaq` | 3.3.0 | amd64/i386 | Just another JSON query tool |
| `jj-cli` | 0.48.0 | amd64/i386 | Jujutsu - an experimental version control system |
| `jnv` | 0.7.1 | amd64/i386 | JSON navigator and interactive filter leveraging jq |
| `joshuto` | 0.9.9 | i386 | Terminal file manager inspired by ranger |
| `jql` | 9.0.6 | amd64/i386 | jql - JSON Query Language - is a fast and simple command-line tool to manipulate JSON data. |
| `just` | 1.60.0 | amd64/i386 | 🤖 Just a command runner |
| `kalker` | 2.2.3 | amd64 | A calculator that supports user-defined functions, variables and units, and can handle fairly ambiguous syntax. |
| `kibi` | 0.3.3 | amd64/i386 | A text editor in less than 1024 lines of code with syntax highlighting, search and more. |
| `kondo` | 0.9.0 | amd64/i386 | kondo is a filesystem cleaning tool that recursively searches directories for known project structures and determines how much space you could save by deleting the unnecessary files. |
| `lazyjj` | 0.5.0 | amd64/i386 | TUI for Jujutsu/jj |
| `lemmeknow` | 0.8.0 | amd64/i386 | Identify any mysterious text or analyze strings from a file |
| `lfs` | 2.10.0 | amd64/i386 | give information on mounted filesystems |
| `licensor` | 2.1.0 | amd64/i386 | write licenses to stdout |
| `loc` | 0.5.0 | amd64/i386 | Count lines of code (cloc) fast. |
| `lolcrab` | 0.4.1 | amd64/i386 | Like lolcat but with noise and more colorful. |
| `lsd` | 1.2.0 | amd64/i386 | An ls command with a lot of pretty colors and some other stuff. |
| `lychee` | 0.25.0 | amd64/i386 | A fast, async link checker |
| `macchina` | 6.4.0 | amd64/i386 | A system information fetcher with an emphasis on performance. |
| `mask` | 0.11.7 | amd64/i386 | A CLI task runner defined by a simple markdown file |
| `mcfly` | 0.9.4 | amd64/i386 | McFly replaces your default ctrl-r shell history search with an intelligent search engine that takes into account your working directory and the context of recently executed commands. McFly's suggestions are prioritized in real time with a small neural network. |
| `mdbook` | 0.5.4 | amd64/i386 | Creates a book from markdown files |
| `mdbook-admonish` | 1.20.0 | amd64/i386 | A preprocessor for mdbook to add Material Design admonishments. |
| `mdbook-epub` | 0.5.4 | amd64/i386 | An EPUB renderer for mdbook. |
| `mdbook-katex` | 0.10.0 | amd64/i386 | mdBook preprocessor rendering LaTeX equations to HTML. |
| `mdbook-mermaid` | 0.17.1 | amd64/i386 | mdbook preprocessor to add mermaid support |
| `mdbook-plantuml` | 2.0.0 | amd64/i386 | A preprocessor for mdbook which will convert plantuml code blocks into inline SVG diagrams |
| `mdbook-toc` | 0.15.4 | amd64/i386 | mdbook preprocessor to add Table of Contents |
| `miniserve` | 0.35.0 | amd64/i386 | For when you really just want to serve some files over HTTP right now! |
| `mprocs` | 0.9.6 | amd64 | TUI for running multiple processes |
| `navi` | 2.24.0 | amd64/i386 | An interactive cheatsheet tool for the command-line |
| `nomino` | 1.6.4 | amd64/i386 | Batch rename utility for developers |
| `nu` | 0.118.0 | amd64/i386 | A new type of shell |
| `numbat-cli` | 1.24.0 | amd64/i386 | A statically typed programming language for scientific computations with first class support for physical dimensions and units. |
| `oha` | 1.17.0 | amd64 | Ohayou(おはよう), HTTP load generator, inspired by rakyll/hey with tui animation. |
| `onefetch` | 3.6.0 | amd64/i386 | Command-line Git information tool |
| `oxipng` | 10.2.1 | amd64/i386 | A lossless PNG compression optimizer |
| `oxker` | 0.14.0 | amd64/i386 | A simple tui to view & control docker containers |
| `pastel` | 0.12.0 | amd64/i386 | A command-line tool to generate, analyze, convert and manipulate colors |
| `pdu` | 0.24.1 | amd64/i386 | Highly parallelized, blazing fast directory tree analyzer |
| `pipes-rs` | 0.1.1 | amd64/i386 | A rust rewrite of pipes.sh |
| `presenterm` | 0.16.1 | amd64/i386 | A terminal slideshow presentation tool |
| `procs` | 0.14.12 | amd64/i386 | A modern replacement for ps |
| `pueue` | 4.0.5 | amd64/i386 | A cli tool for managing long running shell commands. |
| `qrrs` | 0.1.11 | amd64/i386 | CLI QR code generator and reader |
| `rage` | 0.13.0 | amd64/i386 | A simple, secure, and modern encryption tool. |
| `rargs` | 0.3.0 | amd64/i386 | xargs + awk with pattern matching support. |
| `rav1e` | 0.8.1 | i386 | The fastest and safest AV1 encoder |
| `rbw` | 1.15.0 | amd64/i386 | Unofficial Bitwarden CLI |
| `release-plz` | 0.5.1 | amd64/i386 | Update version and changelog based on semantic versioning and conventional commits |
| `repgrep` | 0.17.1 | amd64/i386 | An interactive command line replacer for `ripgrep`. |
| `resvg` | 0.51.0 | amd64/i386 | An SVG rendering library. |
| `ripgrep` | 16.0.0 | amd64/i386 | ripgrep is a line-oriented search tool that recursively searches the current directory for a regex pattern while respecting gitignore rules. ripgrep has first class support on Windows, macOS and Linux. |
| `ripgrep-all` | 0.10.10 | amd64/i386 | rga: ripgrep, but also search in PDFs, E-Books, Office documents, zip, tar.gz, etc. |
| `ripsecrets` | 0.1.11 | amd64/i386 | A command-line tool to prevent committing secret keys into your source code |
| `rm-improved` | 0.13.1 | amd64/i386 | rip: a safe and ergonomic alternative to rm |
| `rnr` | 0.5.1 | amd64/i386 | RnR is a command-line tool to rename multiple files and directories that supports regular expressions |
| `rsclock` | 0.1.12 | amd64/i386 | A simple terminal clock written in Rust. |
| `rsign2` | 0.7.0 | amd64/i386 | Minisign-compatible command-line tool for file signing, signature verification, and key generation in pure Rust, with post-quantum SLH-DSA and Ed25519 signatures. |
| `ruplacer` | 1.0.1 | amd64/i386 | Find and replace text in source files |
| `rust-parallel` | 1.26.0 | amd64/i386 | Fast command line app in rust/tokio to run commands in parallel. Similar interface to GNU parallel or xargs. |
| `rustfilt` | 0.2.2 | amd64/i386 | Demangle Rust symbol names |
| `rustic-rs` | 0.12.1 | amd64/i386 | rustic - fast, encrypted, deduplicated backups powered by Rust |
| `rustscan` | 4.0.1 | amd64/i386 | Faster Nmap Scanning with Rust |
| `rusty-rain` | 0.5.1 | amd64/i386 | Cross platform CMatrix like program. |
| `samply` | 0.13.1 | amd64 | A command line profiler for macOS and Linux. |
| `sccache` | 0.23.0 | amd64/i386 | Sccache is a ccache-like tool. It is used as a compiler wrapper and avoids compilation when possible. Sccache has the capability to utilize caching in remote storage environments, including various cloud storage options, or alternatively, in local storage. |
| `sd` | 1.0.0 | amd64/i386 | An intuitive find & replace CLI |
| `shellharden` | 4.3.2 | amd64/i386 | The corrective bash syntax highlighter |
| `simple-http-server` | 0.8.1 | amd64/i386 | Simple HTTP server |
| `skim` | 6.1.0 | amd64/i386 | Fuzzy Finder in rust! |
| `starship` | 1.28.1 | amd64/i386 | The minimal, blazing-fast, and infinitely customizable prompt for any shell! ☄🌌️ |
| `static-web-server` | 2.44.4 | amd64/i386 | A cross-platform, high-performance and asynchronous web server for static files-serving. |
| `stylua` | 2.7.0 | amd64/i386 | A code formatter for Lua |
| `systemctl-tui` | 0.9.2 | amd64/i386 | A simple TUI for interacting with systemd services and their logs |
| `systeroid` | 0.4.6 | amd64/i386 | A more powerful alternative to sysctl |
| `tabiew` | 0.16.0 | amd64 | A lightweight TUI application to view and query tabular data files, such as CSV, TSV, and parquet. |
| `tailspin` | 7.0.0 | amd64/i386 | A log file highlighter |
| `taplo` | 0.10.0 | amd64/i386 | A CLI for Taplo TOML toolkit |
| `tealdeer` | 1.9.1 | amd64/i386 | Fetch and show tldr help pages for many CLI commands. Full featured offline client with caching support. |
| `teehee` | 0.2.8 | amd64/i386 | Hex editor with inspiration from Vim, Kakoune and Hiew |
| `teip` | 2.2.0 | amd64/i386 | Masking tape to help commands "do one thing well" |
| `tidy-viewer` | 1.8.93 | amd64/i386 | Head, but for CSV files and with color |
| `tokei` | 15.0.0 | amd64/i386 | Count your code, quickly. |
| `tokio-console` | 0.1.14 | amd64/i386 | The Tokio console: a debugger for async Rust. |
| `toml-cli` | 0.2.3 | amd64/i386 | A simple CLI for editing and querying TOML files. |
| `topgrade` | 18.1.1 | amd64/i386 | Upgrade all the things |
| `topiary-cli` | 0.8.0 | amd64/i386 | CLI app for Topiary, the universal code formatter. |
| `trashy` | 2.0.0 | amd64/i386 | trashy is a simple, fast, and featureful alternative to rm and trash-cli. |
| `tre-command` | 0.4.0 | amd64/i386 | Tree command, improved. |
| `tree-sitter-cli` | 0.27.3 | amd64 | CLI tool for developing, testing, and using Tree-sitter parsers |
| `trippy` | 0.13.0 | amd64/i386 | A network diagnostic tool |
| `trunk` | 0.22.3 | amd64/i386 | Build, bundle & ship your Rust WASM application to the web. |
| `tte` | 0.1.2 | amd64/i386 | Time to execute. Application benchmark/timer. |
| `ttyper` | 1.6.0 | amd64/i386 | Terminal-based typing test. |
| `twiggy` | 0.8.0 | amd64/i386 | Twiggy is a code size profiler. |
| `typos` | 1.54.0 | amd64/i386 | Source Code Spelling Correction |
| `uu-diffutils` | 0.6.0 | amd64/i386 | A CLI app for generating diff files |
| `uutils` | 0.13.0 | amd64/i386 | coreutils ~ GNU coreutils (updated); implemented as universal (cross-platform) utils, written in Rust |
| `viddy` | 1.3.1 | amd64/i386 | A modern watch command |
| `viu` | 1.7.0 | amd64/i386 | View images right from the terminal. |
| `vivid` | 0.10.1 | amd64/i386 | LS_COLORS manager with multiple themes |
| `wasm-bindgen-cli` | 0.2.132 | amd64/i386 | Command line interface of the `#[wasm_bindgen]` attribute and project. For more information see https://github.com/wasm-bindgen/wasm-bindgen. |
| `wasm-pack` | 0.15.2 | amd64/i386 | 📦✨ your favorite rust -> wasm workflow tool! |
| `wasm-tools` | 1.264.0 | amd64/i386 | CLI tools for interoperating with WebAssembly files |
| `wasmtime-cli` | 52.0.1 | amd64/i386 | Command-line interface for Wasmtime |
| `watchexec` | 2.10.0 | amd64/i386 | Executes commands in response to file modifications |
| `xan` | 0.61.0 | amd64/i386 | The CSV magician |
| `xh` | 0.26.4 | amd64/i386 | Friendly and fast tool for sending HTTP requests |
| `xplr` | 1.2.2 | amd64 | A hackable, minimal, fast TUI file explorer |
| `xsv` | 0.13.0 | amd64/i386 | A high performance CSV command line toolkit. |
| `yazi-cli` | 26.5.6 | i386 | Yazi command-line interface |
| `zenith` | 0.0.2 | amd64/i386 | A Medical, and Theoretical Science development tool. |
| `zoxide` | 0.11.0 | amd64/i386 | A smarter cd command for your terminal |

## Go tools (139)

| Package | Version | Arch | Description |
|---|---|---|---|
| `act` | 0.2.99 | amd64/i386 | Go tool: github.com/nektos/act |
| `actionlint` | 1.7.12 | amd64/i386 | Go tool: github.com/rhysd/actionlint/cmd/actionlint |
| `age` | 1.4.0 | amd64/i386 | Go tool: filippo.io/age/cmd/age |
| `air` | 1.69.0 | amd64/i386 | Go tool: github.com/air-verse/air |
| `amtool` | 0.35.1 | amd64/i386 | Go tool: github.com/prometheus/alertmanager/cmd/amtool |
| `bbolt` | 1.5.1 | amd64/i386 | Go tool: go.etcd.io/bbolt/cmd/bbolt |
| `bed` | 0.2.9 | amd64/i386 | Go tool: github.com/itchyny/bed/cmd/bed |
| `blackbox-exporter` | 0.30.0 | amd64/i386 | Go tool: github.com/prometheus/blackbox_exporter |
| `bluetuith` | 0.2.7 | amd64/i386 | Go tool: github.com/darkhz/bluetuith |
| `bombardier` | 1.2.6 | amd64/i386 | Go tool: github.com/codesenberg/bombardier |
| `buf` | 1.76.0 | amd64/i386 | Go tool: github.com/bufbuild/buf/cmd/buf |
| `caddy` | 2.11.9 | amd64/i386 | Go tool: github.com/caddyserver/caddy/v2/cmd/caddy |
| `cfssl` | 1.7.2 | amd64/i386 | Go tool: github.com/cloudflare/cfssl/cmd/cfssl |
| `cfssljson` | 1.7.2 | amd64/i386 | Go tool: github.com/cloudflare/cfssl/cmd/cfssljson |
| `cheat` | 0.0.0-20260216134545-b8098dc1b9de | amd64/i386 | Go tool: github.com/cheat/cheat/cmd/cheat |
| `chisel` | 1.13.1 | amd64/i386 | Go tool: github.com/jpillora/chisel |
| `conftest` | 0.71.1 | amd64/i386 | Go tool: github.com/open-policy-agent/conftest |
| `cosign` | 2.6.6 | amd64/i386 | Go tool: github.com/sigstore/cosign/v2/cmd/cosign |
| `crane` | 0.22.1 | amd64/i386 | Go tool: github.com/google/go-containerregistry/cmd/crane |
| `croc` | 10.7.0 | amd64/i386 | Go tool: github.com/schollz/croc/v10 |
| `curlie` | 1.9.0 | amd64/i386 | Go tool: github.com/rs/curlie |
| `dasel` | 2.8.1 | amd64/i386 | Go tool: github.com/tomwright/dasel/v2/cmd/dasel |
| `dbmate` | 2.39.0 | amd64/i386 | Go tool: github.com/amacneil/dbmate/v2 |
| `direnv` | 2.38.2 | amd64/i386 | Go tool: github.com/direnv/direnv/v2 |
| `dive` | 0.13.1 | amd64/i386 | Go tool: github.com/wagoodman/dive |
| `dlv` | 1.28.0 | amd64/i386 | Go tool: github.com/go-delve/delve/cmd/dlv |
| `doggo` | 1.5.1 | amd64/i386 | Go tool: github.com/mr-karan/doggo/cmd/doggo |
| `duf` | 0.9.1 | amd64/i386 | Go tool: github.com/muesli/duf |
| `eget` | 1.3.4 | amd64/i386 | Go tool: github.com/zyedidia/eget |
| `errcheck` | 1.30.0 | amd64/i386 | Go tool: github.com/kisielk/errcheck |
| `evans` | 0.10.11 | amd64/i386 | Go tool: github.com/ktr0731/evans |
| `fm` | 1.2.0 | amd64/i386 | Go tool: github.com/mistakenelf/fm |
| `freeze` | 0.2.2 | amd64/i386 | Go tool: github.com/charmbracelet/freeze |
| `fzf` | 0.77.0 | amd64/i386 | Go tool: github.com/junegunn/fzf |
| `gh` | 2.108.0 | amd64/i386 | Go tool: github.com/cli/cli/v2/cmd/gh |
| `ghq` | 1.12.0 | amd64/i386 | Go tool: github.com/x-motemen/ghq |
| `git-lfs` | 3.8.1 | amd64/i386 | Go tool: github.com/git-lfs/git-lfs/v3 |
| `glow` | 1.5.2 | amd64/i386 | Go tool: github.com/charmbracelet/glow |
| `gofumpt` | 0.12.0 | amd64/i386 | Go tool: mvdan.cc/gofumpt |
| `goimports` | 0.54.0 | amd64/i386 | Go tool: golang.org/x/tools/cmd/goimports |
| `gojq` | 0.12.22 | amd64/i386 | Go tool: github.com/itchyny/gojq/cmd/gojq |
| `gomodifytags` | 1.17.0 | amd64/i386 | Go tool: github.com/fatih/gomodifytags |
| `goose` | 3.30.2 | amd64/i386 | Go tool: github.com/pressly/goose/v3/cmd/goose |
| `gopass` | 1.18.3 | amd64/i386 | Go tool: github.com/gopasspw/gopass |
| `gopls` | 0.25.0 | amd64/i386 | Go tool: golang.org/x/tools/gopls |
| `gops` | 0.3.29 | amd64/i386 | Go tool: github.com/google/gops |
| `gore` | 0.7.0 | amd64/i386 | Go tool: github.com/x-motemen/gore/cmd/gore |
| `goreman` | 0.3.19 | amd64/i386 | Go tool: github.com/mattn/goreman |
| `gosec` | 2.31.0 | amd64/i386 | Go tool: github.com/securego/gosec/v2/cmd/gosec |
| `gotests` | 1.10.2 | amd64/i386 | Go tool: github.com/cweill/gotests/gotests |
| `gotestsum` | 1.13.0 | amd64/i386 | Go tool: gotest.tools/gotestsum |
| `gotop` | 4.2.0 | amd64/i386 | Go tool: github.com/xxxserxxx/gotop/v4/cmd/gotop |
| `gron` | 0.7.1 | amd64/i386 | Go tool: github.com/tomnomnom/gron |
| `grpcurl` | 1.9.4 | amd64/i386 | Go tool: github.com/fullstorydev/grpcurl/cmd/grpcurl |
| `grype` | 0.124.0 | amd64/i386 | Go tool: github.com/anchore/grype/cmd/grype |
| `gum` | 0.17.1 | amd64/i386 | Go tool: github.com/charmbracelet/gum |
| `gup` | 1.12.3 | amd64/i386 | Go tool: github.com/nao1215/gup |
| `headscale` | 0.29.9 | amd64/i386 | Go tool: github.com/juanfont/headscale/cmd/headscale |
| `hey` | 0.1.5 | amd64/i386 | Go tool: github.com/rakyll/hey |
| `hivemind` | 1.1.0 | amd64/i386 | Go tool: github.com/DarthSim/hivemind |
| `httpstat` | 1.3.0 | amd64/i386 | Go tool: github.com/davecheney/httpstat |
| `impl` | 1.5.0 | amd64/i386 | Go tool: github.com/josharian/impl |
| `jid` | 1.1.3 | amd64/i386 | Go tool: github.com/simeji/jid/cmd/jid |
| `jira` | 1.8.0 | amd64/i386 | Go tool: github.com/ankitpokhrel/jira-cli/cmd/jira |
| `kail` | 0.17.4 | amd64/i386 | Go tool: github.com/boz/kail/cmd/kail |
| `kind` | 0.33.0 | amd64/i386 | Go tool: sigs.k8s.io/kind |
| `ko` | 0.19.2 | amd64/i386 | Go tool: github.com/google/ko |
| `kopia` | 0.23.1 | amd64/i386 | Go tool: github.com/kopia/kopia |
| `krew` | 0.5.0 | amd64/i386 | Go tool: sigs.k8s.io/krew/cmd/krew |
| `kube-score` | 1.20.0 | amd64/i386 | Go tool: github.com/zegl/kube-score/cmd/kube-score |
| `kubecolor` | 0.9.0 | amd64/i386 | Go tool: github.com/kubecolor/kubecolor |
| `kubeconform` | 0.8.0 | amd64/i386 | Go tool: github.com/yannh/kubeconform/cmd/kubeconform |
| `kubectx` | 0.11.0 | amd64/i386 | Go tool: github.com/ahmetb/kubectx/cmd/kubectx |
| `kubelogin` | 1.36.5 | amd64/i386 | Go tool: github.com/int128/kubelogin |
| `kubens` | 0.11.0 | amd64/i386 | Go tool: github.com/ahmetb/kubectx/cmd/kubens |
| `kustomize` | 5.8.3 | amd64/i386 | Go tool: sigs.k8s.io/kustomize/kustomize/v5 |
| `lazydocker` | 0.25.2 | amd64/i386 | Go tool: github.com/jesseduffield/lazydocker |
| `lazygit` | 0.69.0 | amd64/i386 | Go tool: github.com/jesseduffield/lazygit |
| `lazysql` | 0.7.0 | amd64/i386 | Go tool: github.com/jorgerojas26/lazysql |
| `lefthook` | 1.13.6 | amd64 | Go tool: github.com/evilmartians/lefthook |
| `lego` | 4.35.2 | amd64/i386 | Go tool: github.com/go-acme/lego/v4/cmd/lego |
| `lf` | 0.0.0-20261119225106-8b8780299a83 | amd64/i386 | Go tool: github.com/gokcehan/lf |
| `mage` | 1.17.2 | amd64/i386 | Go tool: github.com/magefile/mage |
| `mc` | 0.0.0-20251106162529-77f82e18b540 | amd64/i386 | Go tool: github.com/minio/mc |
| `misspell` | 0.3.4 | amd64/i386 | Go tool: github.com/client9/misspell/cmd/misspell |
| `mkcert` | 1.4.4 | amd64/i386 | Go tool: filippo.io/mkcert |
| `mlr` | 6.25.0 | amd64/i386 | Go tool: github.com/johnkerl/miller/v6/cmd/mlr |
| `mockery` | 2.53.8 | amd64/i386 | Go tool: github.com/vektra/mockery/v2 |
| `mockgen` | 0.6.0 | amd64/i386 | Go tool: go.uber.org/mock/mockgen |
| `mods` | 1.8.1 | amd64/i386 | Go tool: github.com/charmbracelet/mods |
| `mysqld-exporter` | 0.21.0 | amd64/i386 | Go tool: github.com/prometheus/mysqld_exporter |
| `nebula` | 1.12.0 | amd64/i386 | Go tool: github.com/slackhq/nebula/cmd/nebula |
| `nebula-cert` | 1.12.0 | amd64/i386 | Go tool: github.com/slackhq/nebula/cmd/nebula-cert |
| `nfpm` | 2.49.2 | amd64/i386 | Go tool: github.com/goreleaser/nfpm/v2/cmd/nfpm |
| `node-exporter` | 1.13.1 | amd64/i386 | Go tool: github.com/prometheus/node_exporter |
| `oapi-codegen` | 2.9.0 | amd64/i386 | Go tool: github.com/oapi-codegen/oapi-codegen/v2/cmd/oapi-codegen |
| `oras` | 1.5.0 | amd64/i386 | Go tool: oras.land/oras/cmd/oras |
| `peco` | 0.6.0 | amd64/i386 | Go tool: github.com/peco/peco/cmd/peco |
| `pet` | 1.0.1 | amd64/i386 | Go tool: github.com/knqyf263/pet |
| `pop` | 0.5.0 | amd64/i386 | Go tool: github.com/charmbracelet/pop |
| `popeye` | 0.22.1 | amd64 | Go tool: github.com/derailed/popeye |
| `protoc-gen-go` | 1.36.12 | amd64/i386 | Go tool: google.golang.org/protobuf/cmd/protoc-gen-go |
| `protolint` | 0.60.0 | amd64/i386 | Go tool: github.com/yoheimuta/protolint/cmd/protolint |
| `pup` | 0.4.0 | i386 | Go tool: github.com/ericchiang/pup |
| `pushgateway` | 1.11.5 | amd64/i386 | Go tool: github.com/prometheus/pushgateway |
| `rclone` | 1.76.1 | amd64/i386 | Go tool: github.com/rclone/rclone |
| `redis-exporter` | 1.101.1 | amd64/i386 | Go tool: github.com/oliver006/redis_exporter |
| `restic` | 0.20.0 | amd64/i386 | Go tool: github.com/restic/restic/cmd/restic |
| `revive` | 1.18.0 | amd64/i386 | Go tool: github.com/mgechev/revive |
| `scc` | 3.7.0 | amd64/i386 | Go tool: github.com/boyter/scc/v3 |
| `sesh` | 2.40.0 | amd64/i386 | Go tool: github.com/joshmedeski/sesh/v2 |
| `shfmt` | 3.15.0 | amd64/i386 | Go tool: mvdan.cc/sh/v3/cmd/shfmt |
| `skate` | 1.1.0 | amd64/i386 | Go tool: github.com/charmbracelet/skate |
| `slides` | 0.9.0 | amd64/i386 | Go tool: github.com/maaslalani/slides |
| `soft` | 0.12.4 | amd64/i386 | Go tool: github.com/charmbracelet/soft-serve/cmd/soft |
| `sops` | 3.13.3 | amd64/i386 | Go tool: github.com/getsops/sops/v3/cmd/sops |
| `sql-migrate` | 1.8.1 | amd64/i386 | Go tool: github.com/rubenv/sql-migrate/sql-migrate |
| `sqlc` | 1.32.0 | amd64/i386 | Go tool: github.com/sqlc-dev/sqlc/cmd/sqlc |
| `staticcheck` | 0.8.2 | amd64/i386 | Go tool: honnef.co/go/tools/cmd/staticcheck |
| `statsd-exporter` | 0.31.0 | amd64/i386 | Go tool: github.com/prometheus/statsd_exporter |
| `step` | 0.31.1 | amd64/i386 | Go tool: github.com/smallstep/cli/cmd/step |
| `stern` | 1.35.0 | amd64/i386 | Go tool: github.com/stern/stern |
| `swag` | 1.16.6 | amd64/i386 | Go tool: github.com/swaggo/swag/cmd/swag |
| `syft` | 1.58.0 | amd64/i386 | Go tool: github.com/anchore/syft/cmd/syft |
| `tailscale` | 1.106.8 | amd64/i386 | Go tool: tailscale.com/cmd/tailscale |
| `tailscaled` | 1.106.8 | amd64/i386 | Go tool: tailscale.com/cmd/tailscaled |
| `task` | 3.55.0 | amd64/i386 | Go tool: github.com/go-task/task/v3/cmd/task |
| `termshark` | 2.4.0 | amd64/i386 | Go tool: github.com/gcla/termshark/v2/cmd/termshark |
| `terraform-docs` | 0.25.1 | amd64/i386 | Go tool: github.com/terraform-docs/terraform-docs |
| `terragrunt` | 1.2.4 | amd64/i386 | Go tool: github.com/gruntwork-io/terragrunt |
| `tflint` | 0.66.0 | amd64/i386 | Go tool: github.com/terraform-linters/tflint |
| `vegeta` | 12.13.0 | amd64/i386 | Go tool: github.com/tsenart/vegeta/v12 |
| `vhs` | 0.12.2 | amd64/i386 | Go tool: github.com/charmbracelet/vhs |
| `walk` | 1.14.0 | amd64/i386 | Go tool: github.com/antonmedv/walk |
| `webhook` | 0.0.0-20260904180256-2bbdeb9f90b5 | amd64/i386 | Go tool: github.com/adnanh/webhook |
| `xcaddy` | 0.4.7 | amd64/i386 | Go tool: github.com/caddyserver/xcaddy/cmd/xcaddy |
| `yaegi` | 0.16.3 | amd64/i386 | Go tool: github.com/traefik/yaegi/cmd/yaegi |
| `yamlfmt` | 0.21.0 | amd64/i386 | Go tool: github.com/google/yamlfmt/cmd/yamlfmt |
| `yq` | 4.55.1 | amd64/i386 | Go tool: github.com/mikefarah/yq/v4 |

## Fonts (Nerd Fonts) (61)

| Package | Version | Arch | Description |
|---|---|---|---|
| `nerd-font-0xproto` | 3.5.1 | all | Nerd Fonts: 0xProto (patched programming font with icons) |
| `nerd-font-3270` | 3.5.1 | all | Nerd Fonts: 3270 (patched programming font with icons) |
| `nerd-font-agave` | 3.5.1 | all | Nerd Fonts: Agave (patched programming font with icons) |
| `nerd-font-anonymouspro` | 3.5.1 | all | Nerd Fonts: AnonymousPro (patched programming font with icons) |
| `nerd-font-arimo` | 3.5.1 | all | Nerd Fonts: Arimo (patched programming font with icons) |
| `nerd-font-aurulentsansmono` | 3.5.1 | all | Nerd Fonts: AurulentSansMono (patched programming font with icons) |
| `nerd-font-bigblueterminal` | 3.5.1 | all | Nerd Fonts: BigBlueTerminal (patched programming font with icons) |
| `nerd-font-bitstreamverasansmono` | 3.5.1 | all | Nerd Fonts: BitstreamVeraSansMono (patched programming font with icons) |
| `nerd-font-cascadiacode` | 3.5.1 | all | Nerd Fonts: CascadiaCode (patched programming font with icons) |
| `nerd-font-cascadiamono` | 3.5.1 | all | Nerd Fonts: CascadiaMono (patched programming font with icons) |
| `nerd-font-codenewroman` | 3.5.1 | all | Nerd Fonts: CodeNewRoman (patched programming font with icons) |
| `nerd-font-comicshannsmono` | 3.5.1 | all | Nerd Fonts: ComicShannsMono (patched programming font with icons) |
| `nerd-font-commitmono` | 3.5.1 | all | Nerd Fonts: CommitMono (patched programming font with icons) |
| `nerd-font-cousine` | 3.5.1 | all | Nerd Fonts: Cousine (patched programming font with icons) |
| `nerd-font-d2coding` | 3.5.1 | all | Nerd Fonts: D2Coding (patched programming font with icons) |
| `nerd-font-daddytimemono` | 3.5.1 | all | Nerd Fonts: DaddyTimeMono (patched programming font with icons) |
| `nerd-font-dejavusansmono` | 3.5.1 | all | Nerd Fonts: DejaVuSansMono (patched programming font with icons) |
| `nerd-font-departuremono` | 3.5.1 | all | Nerd Fonts: DepartureMono (patched programming font with icons) |
| `nerd-font-droidsansmono` | 3.5.1 | all | Nerd Fonts: DroidSansMono (patched programming font with icons) |
| `nerd-font-envycoder` | 3.5.1 | all | Nerd Fonts: EnvyCodeR (patched programming font with icons) |
| `nerd-font-fantasquesansmono` | 3.5.1 | all | Nerd Fonts: FantasqueSansMono (patched programming font with icons) |
| `nerd-font-firacode` | 3.5.1 | all | Nerd Fonts: FiraCode (patched programming font with icons) |
| `nerd-font-firamono` | 3.5.1 | all | Nerd Fonts: FiraMono (patched programming font with icons) |
| `nerd-font-geistmono` | 3.5.1 | all | Nerd Fonts: GeistMono (patched programming font with icons) |
| `nerd-font-go-mono` | 3.5.1 | all | Nerd Fonts: Go-Mono (patched programming font with icons) |
| `nerd-font-gohu` | 3.5.1 | all | Nerd Fonts: Gohu (patched programming font with icons) |
| `nerd-font-hack` | 3.5.1 | all | Nerd Fonts: Hack (patched programming font with icons) |
| `nerd-font-hasklig` | 3.5.1 | all | Nerd Fonts: Hasklig (patched programming font with icons) |
| `nerd-font-heavydata` | 3.5.1 | all | Nerd Fonts: HeavyData (patched programming font with icons) |
| `nerd-font-hermit` | 3.5.1 | all | Nerd Fonts: Hermit (patched programming font with icons) |
| `nerd-font-ia-writer` | 3.5.1 | all | Nerd Fonts: iA-Writer (patched programming font with icons) |
| `nerd-font-ibmplexmono` | 3.5.1 | all | Nerd Fonts: IBMPlexMono (patched programming font with icons) |
| `nerd-font-inconsolata` | 3.5.1 | all | Nerd Fonts: Inconsolata (patched programming font with icons) |
| `nerd-font-inconsolatago` | 3.5.1 | all | Nerd Fonts: InconsolataGo (patched programming font with icons) |
| `nerd-font-inconsolatalgc` | 3.5.1 | all | Nerd Fonts: InconsolataLGC (patched programming font with icons) |
| `nerd-font-intelonemono` | 3.5.1 | all | Nerd Fonts: IntelOneMono (patched programming font with icons) |
| `nerd-font-jetbrainsmono` | 3.5.1 | all | Nerd Fonts: JetBrainsMono (patched programming font with icons) |
| `nerd-font-lekton` | 3.5.1 | all | Nerd Fonts: Lekton (patched programming font with icons) |
| `nerd-font-liberationmono` | 3.5.1 | all | Nerd Fonts: LiberationMono (patched programming font with icons) |
| `nerd-font-lilex` | 3.5.1 | all | Nerd Fonts: Lilex (patched programming font with icons) |
| `nerd-font-martianmono` | 3.5.1 | all | Nerd Fonts: MartianMono (patched programming font with icons) |
| `nerd-font-meslo` | 3.5.1 | all | Nerd Fonts: Meslo (patched programming font with icons) |
| `nerd-font-monofur` | 3.5.1 | all | Nerd Fonts: Monofur (patched programming font with icons) |
| `nerd-font-monoid` | 3.5.1 | all | Nerd Fonts: Monoid (patched programming font with icons) |
| `nerd-font-mononoki` | 3.5.1 | all | Nerd Fonts: Mononoki (patched programming font with icons) |
| `nerd-font-nerdfontssymbolsonly` | 3.5.1 | all | Nerd Fonts: NerdFontsSymbolsOnly (patched programming font with icons) |
| `nerd-font-opendyslexic` | 3.5.1 | all | Nerd Fonts: OpenDyslexic (patched programming font with icons) |
| `nerd-font-overpass` | 3.5.1 | all | Nerd Fonts: Overpass (patched programming font with icons) |
| `nerd-font-profont` | 3.5.1 | all | Nerd Fonts: ProFont (patched programming font with icons) |
| `nerd-font-proggyclean` | 3.5.1 | all | Nerd Fonts: ProggyClean (patched programming font with icons) |
| `nerd-font-recursive` | 3.5.1 | all | Nerd Fonts: Recursive (patched programming font with icons) |
| `nerd-font-robotomono` | 3.5.1 | all | Nerd Fonts: RobotoMono (patched programming font with icons) |
| `nerd-font-sharetechmono` | 3.5.1 | all | Nerd Fonts: ShareTechMono (patched programming font with icons) |
| `nerd-font-sourcecodepro` | 3.5.1 | all | Nerd Fonts: SourceCodePro (patched programming font with icons) |
| `nerd-font-spacemono` | 3.5.1 | all | Nerd Fonts: SpaceMono (patched programming font with icons) |
| `nerd-font-terminus` | 3.5.1 | all | Nerd Fonts: Terminus (patched programming font with icons) |
| `nerd-font-tinos` | 3.5.1 | all | Nerd Fonts: Tinos (patched programming font with icons) |
| `nerd-font-ubuntu` | 3.5.1 | all | Nerd Fonts: Ubuntu (patched programming font with icons) |
| `nerd-font-ubuntumono` | 3.5.1 | all | Nerd Fonts: UbuntuMono (patched programming font with icons) |
| `nerd-font-ubuntusans` | 3.5.1 | all | Nerd Fonts: UbuntuSans (patched programming font with icons) |
| `nerd-font-victormono` | 3.5.1 | all | Nerd Fonts: VictorMono (patched programming font with icons) |

## Zsh plugins and themes (40)

| Package | Version | Arch | Description |
|---|---|---|---|
| `fast-syntax-highlighting` | 0.0.20270101 | all | Zsh plugin: zdharma-continuum/fast-syntax-highlighting |
| `forgit` | 0.0.20270101 | all | Zsh plugin: wfxr/forgit |
| `fzf-tab` | 0.0.20270101 | all | Zsh plugin: Aloxaf/fzf-tab |
| `powerlevel10k` | 0.0.20270101 | all | Zsh theme: romkatv/powerlevel10k |
| `pure-prompt` | 0.0.20270101 | all | Zsh theme: sindresorhus/pure |
| `spaceship-prompt` | 0.0.20270101 | all | Zsh theme: spaceship-prompt/spaceship-prompt |
| `zsh-agkozak-zsh-prompt` | 0.0.20270101 | all | Zsh plugin: A fast, asynchronous Zsh prompt with color ASCII indicators of Git, exit, SSH, virtual environment, and vi mode status.  |
| `zsh-agnoster-zsh-theme` | 0.0.20270101 | all | Zsh theme: A ZSH theme designed to disclose information contextually, with a powerline aesthetic |
| `zsh-alias-tips` | 0.0.20270101 | all | Zsh plugin: An oh-my-zsh plugin to help remembering those aliases you defined once |
| `zsh-alien` | 0.0.20270101 | all | Zsh theme: An asynchronous zsh prompt |
| `zsh-antidote` | 0.0.20270101 | all | Zsh plugin: ⚗️ antidote - the cure to slow zsh plugin management (https://antidote.sh) |
| `zsh-antigen` | 0.0.20270101 | all | Zsh plugin: The plugin manager for zsh. |
| `zsh-auto-notify` | 0.0.20270101 | all | Zsh plugin:  ⏰ ZSH plugin that automatically sends out a notification when a long running task has completed. |
| `zsh-autocomplete` | 0.0.20270101 | all | Zsh plugin: 🤖 Real-time type-ahead completion for Zsh. Asynchronous find-as-you-type autocompletion. |
| `zsh-autopair` | 0.0.20270101 | all | Zsh plugin: hlissner/zsh-autopair |
| `zsh-autosuggestions` | 0.0.20270101 | all | Zsh plugin: zsh-users/zsh-autosuggestions |
| `zsh-bd` | 0.0.20270101 | all | Zsh plugin: Tarrasch/zsh-bd |
| `zsh-bullet-train-zsh` | 0.0.20270101 | all | Zsh theme: :bullettrain_side: An oh-my-zsh shell theme based on the Powerline Vim plugin |
| `zsh-colored-man-pages` | 0.0.20270101 | all | Zsh plugin: zsh plugin that colorifies man pages |
| `zsh-completions` | 0.0.20270101 | all | Zsh plugin: zsh-users/zsh-completions |
| `zsh-defer` | 0.0.20270101 | all | Zsh plugin: romkatv/zsh-defer |
| `zsh-enhancd` | 0.0.20270101 | all | Zsh plugin: b4b4r07/enhancd |
| `zsh-evalcache` | 0.0.20270101 | all | Zsh plugin: :hatching_chick: zsh plugin to cache eval loads to improve shell startup time |
| `zsh-fz` | 0.0.20270101 | all | Zsh plugin: changyuheng/fz |
| `zsh-fzf-zsh-plugin` | 0.0.20270101 | all | Zsh plugin: ZSH plugin to enable fzf searches of a lot more stuff - docker, tmux, homebrew and more. |
| `zsh-geometry` | 0.0.20270101 | all | Zsh theme: geometry is a minimal, composable zsh prompt |
| `zsh-history-search-multi-word` | 0.0.20270101 | all | Zsh plugin: zdharma-continuum/history-search-multi-word |
| `zsh-history-substring-search` | 0.0.20270101 | all | Zsh plugin: zsh-users/zsh-history-substring-search |
| `zsh-lambda-mod-zsh-theme` | 0.0.20270101 | all | Zsh theme: A simple zsh theme. |
| `zsh-nvm` | 0.0.20270101 | all | Zsh plugin: Zsh plugin for installing, updating and loading nvm |
| `zsh-per-directory-history` | 0.0.20270101 | all | Zsh plugin: Per directory history for zsh, as well as global history, and the ability to toggle between them with ^G. |
| `zsh-prezto` | 0.0.20270101 | all | Zsh plugin: The configuration framework for Zsh |
| `zsh-sudo` | 0.0.20270101 | all | Zsh plugin: Extracted "sudo" plugin from oh-my-zsh |
| `zsh-syntax-highlighting` | 0.0.20270101 | all | Zsh plugin: zsh-users/zsh-syntax-highlighting |
| `zsh-typewritten` | 0.0.20270101 | all | Zsh theme: A minimal, lightweight, informative zsh prompt theme |
| `zsh-vi-mode` | 0.0.20270101 | all | Zsh plugin: jeffreytse/zsh-vi-mode |
| `zsh-you-should-use` | 0.0.20270101 | all | Zsh plugin: MichaelAquilina/zsh-you-should-use |
| `zsh-z` | 0.0.20270101 | all | Zsh plugin: agkozak/zsh-z |
| `zsh-zinit` | 0.0.20270101 | all | Zsh plugin: 🌻 Flexible and fast ZSH plugin manager |
| `zsh-zplug` | 0.0.20270101 | all | Zsh plugin: A next-generation plugin manager for zsh — manage plugins, commands, and themes from GitHub, Bitbucket, oh-my-zsh, pre |

## Tmux plugins (28)

| Package | Version | Arch | Description |
|---|---|---|---|
| `tmux-battery` | 0.0.20270101 | all | Tmux plugin: Plug and play battery percentage and icon indicator for Tmux. |
| `tmux-catppuccin` | 0.0.20270101 | all | Tmux plugin: catppuccin/tmux |
| `tmux-continuum` | 0.0.20270101 | all | Tmux plugin: tmux-plugins/tmux-continuum |
| `tmux-copycat` | 0.0.20270101 | all | Tmux plugin: tmux-plugins/tmux-copycat |
| `tmux-cpu` | 0.0.20270101 | all | Tmux plugin: Plug and play cpu percentage and icon indicator for Tmux.  |
| `tmux-dracula` | 0.0.20270101 | all | Tmux plugin: dracula/tmux |
| `tmux-example-plugin` | 0.0.20270101 | all | Tmux plugin: Example Tmux plugin that actually demonstrates how to build plugins for Tmux. The accompanying tutorial is here: https:/ |
| `tmux-fpp` | 0.0.20270101 | all | Tmux plugin: Quickly open any path on your terminal window in your $EDITOR of choice! |
| `tmux-fzf` | 0.0.20270101 | all | Tmux plugin: sainnhe/tmux-fzf |
| `tmux-fzf-url` | 0.0.20270101 | all | Tmux plugin: 🚀 Quickly open urls on your terminal screen! |
| `tmux-jump` | 0.0.20270101 | all | Tmux plugin: Vimium/Easymotion like navigation for tmux. |
| `tmux-logging` | 0.0.20270101 | all | Tmux plugin: Easy logging and screen capturing for Tmux. |
| `tmux-online-status` | 0.0.20270101 | all | Tmux plugin: Tmux plugin that displays online status of your computer. |
| `tmux-open` | 0.0.20270101 | all | Tmux plugin: tmux-plugins/tmux-open |
| `tmux-pain-control` | 0.0.20270101 | all | Tmux plugin: tmux-plugins/tmux-pain-control |
| `tmux-plugin-sysstat` | 0.0.20270101 | all | Tmux plugin: Prints CPU usage, memory & swap, load average, net I/O metrics in Tmux status bar |
| `tmux-power` | 0.0.20270101 | all | Tmux plugin: wfxr/tmux-power |
| `tmux-prefix-highlight` | 0.0.20270101 | all | Tmux plugin: tmux-plugins/tmux-prefix-highlight |
| `tmux-resurrect` | 0.0.20270101 | all | Tmux plugin: tmux-plugins/tmux-resurrect |
| `tmux-sensible` | 0.0.20270101 | all | Tmux plugin: tmux-plugins/tmux-sensible |
| `tmux-sessionist` | 0.0.20270101 | all | Tmux plugin: tmux-plugins/tmux-sessionist |
| `tmux-sidebar` | 0.0.20270101 | all | Tmux plugin: A sidebar with the directory tree for the current path. Tries to make tmux more IDE like. |
| `tmux-tilish` | 0.0.20270101 | all | Tmux plugin: Plugin which makes tmux work and feel like i3wm |
| `tmux-tokyo-night` | 0.0.20270101 | all | Tmux plugin: janoamaral/tokyo-night-tmux |
| `tmux-tpm` | 0.0.20270101 | all | Tmux plugin: tmux-plugins/tpm |
| `tmux-urlview` | 0.0.20270101 | all | Tmux plugin: Quickly open any url on your terminal window! |
| `tmux-vim-tmux-navigator` | 0.0.20270101 | all | Tmux plugin: Seamless navigation between tmux panes and vim splits |
| `tmux-yank` | 0.0.20270101 | all | Tmux plugin: tmux-plugins/tmux-yank |

## Vim plugins (117)

| Package | Version | Arch | Description |
|---|---|---|---|
| `ale` | 0.0.20270101 | all | Vim plugin: dense-analysis/ale |
| `ctrlp-vim` | 0.0.20270101 | all | Vim plugin: ctrlpvim/ctrlp.vim |
| `goyo-vim` | 0.0.20270101 | all | Vim plugin: junegunn/goyo.vim |
| `indentline` | 0.0.20270101 | all | Vim plugin: Yggdroot/indentLine |
| `limelight-vim` | 0.0.20270101 | all | Vim plugin: junegunn/limelight.vim |
| `nerdcommenter` | 0.0.20270101 | all | Vim plugin: preservim/nerdcommenter |
| `rust-vim` | 0.0.20270101 | all | Vim plugin: rust-lang/rust.vim |
| `tagbar` | 0.0.20270101 | all | Vim plugin: preservim/tagbar |
| `undotree` | 0.0.20270101 | all | Vim plugin: mbbill/undotree |
| `vim-abolish` | 0.0.20270101 | all | Vim plugin: tpope/vim-abolish |
| `vim-airline` | 0.0.20270101 | all | Vim plugin: vim-airline/vim-airline |
| `vim-airline-themes` | 0.0.20270101 | all | Vim plugin: vim-airline/vim-airline-themes |
| `vim-apathy` | 0.0.20270101 | all | Vim plugin: apathy.vim: Set the 'path' option for miscellaneous file types |
| `vim-apprentice` | 0.0.20270101 | all | Vim plugin: A dark, low-contrast, Vim colorscheme. |
| `vim-asyncomplete` | 0.0.20270101 | all | Vim plugin: async completion in pure vim script for vim8 and neovim |
| `vim-auto-pairs` | 0.0.20270101 | all | Vim plugin: Vim plugin, insert or delete brackets, parens, quotes in pair |
| `vim-ayu` | 0.0.20270101 | all | Vim plugin: Modern theme for modern VIMs |
| `vim-base16` | 0.0.20270101 | all | Vim plugin: Base16 for Vim |
| `vim-better-whitespace` | 0.0.20270101 | all | Vim plugin: ntpeters/vim-better-whitespace |
| `vim-catppuccin` | 0.0.20270101 | all | Vim plugin: catppuccin/vim |
| `vim-characterize` | 0.0.20270101 | all | Vim plugin: characterize.vim: Unicode character metadata |
| `vim-closetag` | 0.0.20270101 | all | Vim plugin: Auto close (X)HTML tags |
| `vim-colors-solarized` | 0.0.20270101 | all | Vim plugin: precision colorscheme for the vim text editor |
| `vim-commentary` | 0.0.20270101 | all | Vim plugin: tpope/vim-commentary |
| `vim-css-color` | 0.0.20270101 | all | Vim plugin: Preview colours in source code while editing |
| `vim-css3-syntax` | 0.0.20270101 | all | Vim plugin: CSS3 syntax (and syntax defined in some foreign specifications) support for Vim's built-in syntax/css.vim |
| `vim-ctrlsf` | 0.0.20270101 | all | Vim plugin: A text searching plugin mimics Ctrl-Shift-F on Sublime Text 2 |
| `vim-dadbod` | 0.0.20270101 | all | Vim plugin: dadbod.vim: Modern database interface for Vim |
| `vim-delimitmate` | 0.0.20270101 | all | Vim plugin: Vim plugin, provides insert mode auto-completion for quotes, parens, brackets, etc. |
| `vim-devicons` | 0.0.20270101 | all | Vim plugin: Adds file type icons to Vim plugins such as: NERDTree, vim-airline, CtrlP, unite, Denite, lightline, vim-startify and ma |
| `vim-dispatch` | 0.0.20270101 | all | Vim plugin: dispatch.vim: Asynchronous build and test dispatcher |
| `vim-dracula` | 0.0.20270101 | all | Vim plugin: dracula/vim |
| `vim-easy-align` | 0.0.20270101 | all | Vim plugin: junegunn/vim-easy-align |
| `vim-easymotion` | 0.0.20270101 | all | Vim plugin: Vim motions on speed! |
| `vim-edge` | 0.0.20270101 | all | Vim plugin: Clean & Elegant Color Scheme inspired by Atom One and Material |
| `vim-emmet` | 0.0.20270101 | all | Vim plugin: emmet for vim: http://emmet.io/ |
| `vim-endwise` | 0.0.20270101 | all | Vim plugin: endwise.vim: Wisely add  |
| `vim-eunuch` | 0.0.20270101 | all | Vim plugin: tpope/vim-eunuch |
| `vim-everforest` | 0.0.20270101 | all | Vim plugin: 🌲 Comfortable & Pleasant Color Scheme for Vim |
| `vim-far` | 0.0.20270101 | all | Vim plugin: Find And Replace Vim plugin |
| `vim-ferret` | 0.0.20270101 | all | Vim plugin: 🐀 Enhanced multi-file search for Vim |
| `vim-fugitive` | 0.0.20270101 | all | Vim plugin: tpope/vim-fugitive |
| `vim-fzf` | 0.0.20270101 | all | Vim plugin: junegunn/fzf.vim |
| `vim-git` | 0.0.20270101 | all | Vim plugin: Vim Git runtime files |
| `vim-gitgutter` | 0.0.20270101 | all | Vim plugin: airblade/vim-gitgutter |
| `vim-go` | 0.0.20270101 | all | Vim plugin: fatih/vim-go |
| `vim-grepper` | 0.0.20270101 | all | Vim plugin: :space_invader: Helps you win at grep. |
| `vim-gruvbox` | 0.0.20270101 | all | Vim plugin: morhetz/gruvbox |
| `vim-gruvbox-material` | 0.0.20270101 | all | Vim plugin: Gruvbox with Material Palette |
| `vim-gruvbox8` | 0.0.20270101 | all | Vim plugin: A simplified and optimized Gruvbox colorscheme for Vim |
| `vim-gutentags` | 0.0.20270101 | all | Vim plugin: A Vim plugin that manages your tag files |
| `vim-hybrid` | 0.0.20270101 | all | Vim plugin: A dark color scheme for Vim |
| `vim-iceberg` | 0.0.20270101 | all | Vim plugin: :antarctica: Bluish color scheme for Vim and Neovim |
| `vim-indent-guides` | 0.0.20270101 | all | Vim plugin: nathanaelkane/vim-indent-guides |
| `vim-javascript` | 0.0.20270101 | all | Vim plugin: Vastly improved Javascript indentation and syntax support in Vim. |
| `vim-jdaddy` | 0.0.20270101 | all | Vim plugin: jdaddy.vim: JSON manipulation and pretty printing |
| `vim-jedi` | 0.0.20270101 | all | Vim plugin: Using the jedi autocompletion library for VIM. |
| `vim-jellybeans` | 0.0.20270101 | all | Vim plugin: A colorful, dark color scheme for Vim. |
| `vim-json` | 0.0.20270101 | all | Vim plugin: A better JSON for Vim: distinct highlighting of keywords vs values, JSON-specific (non-JS) warnings, quote concealing. P |
| `vim-jsx-pretty` | 0.0.20270101 | all | Vim plugin: :flashlight: [Vim script] JSX and TSX syntax pretty highlighting for vim. |
| `vim-lightline` | 0.0.20270101 | all | Vim plugin: itchyny/lightline.vim |
| `vim-lsp` | 0.0.20270101 | all | Vim plugin: async language server protocol plugin for vim and neovim |
| `vim-lsp-settings` | 0.0.20270101 | all | Vim plugin: Auto configurations for Language Server for vim-lsp |
| `vim-markdown` | 0.0.20270101 | all | Vim plugin: preservim/vim-markdown |
| `vim-material` | 0.0.20270101 | all | Vim plugin: 🎨 A port of the Material color scheme for Vim/Neovim |
| `vim-molokai` | 0.0.20270101 | all | Vim plugin: Molokai color scheme for Vim |
| `vim-moonfly-colors` | 0.0.20270101 | all | Vim plugin: A dark charcoal theme for modern Neovim & classic Vim |
| `vim-mundo` | 0.0.20270101 | all | Vim plugin: :christmas_tree: Vim undo tree visualizer |
| `vim-nerdtree` | 0.0.20270101 | all | Vim plugin: preservim/nerdtree |
| `vim-nightfly-colors` | 0.0.20270101 | all | Vim plugin: A dark midnight theme for modern Neovim & classic Vim |
| `vim-nord` | 0.0.20270101 | all | Vim plugin: An arctic, north-bluish clean and elegant Vim theme. |
| `vim-obsession` | 0.0.20270101 | all | Vim plugin: obsession.vim: continuously updated session files |
| `vim-oceanic-next` | 0.0.20270101 | all | Vim plugin: Oceanic Next theme for neovim |
| `vim-one` | 0.0.20270101 | all | Vim plugin: Adaptation of one-light and one-dark colorschemes for Vim |
| `vim-onedark` | 0.0.20270101 | all | Vim plugin: A dark Vim/Neovim color scheme inspired by Atom's One Dark syntax theme. |
| `vim-onehalf` | 0.0.20270101 | all | Vim plugin: Clean, vibrant and pleasing color schemes for Vim, Sublime Text, iTerm, gnome-terminal and more. |
| `vim-papercolor-theme` | 0.0.20270101 | all | Vim plugin: :art: Light & Dark Vim color schemes inspired by Google's Material Design |
| `vim-peekaboo` | 0.0.20270101 | all | Vim plugin: :eyes: " / @ / CTRL-R |
| `vim-plug` | 0.0.20270101 | all | Vim plugin: junegunn/vim-plug |
| `vim-polyglot` | 0.0.20270101 | all | Vim plugin: sheerun/vim-polyglot |
| `vim-projectionist` | 0.0.20270101 | all | Vim plugin: projectionist.vim: Granular project configuration |
| `vim-python-pep8-indent` | 0.0.20270101 | all | Vim plugin: A nicer Python indentation style for vim. |
| `vim-python-syntax` | 0.0.20270101 | all | Vim plugin: Python syntax highlighting for Vim |
| `vim-ragtag` | 0.0.20270101 | all | Vim plugin: ragtag.vim: ghetto HTML/XML mappings (formerly allml.vim) |
| `vim-repeat` | 0.0.20270101 | all | Vim plugin: tpope/vim-repeat |
| `vim-rhubarb` | 0.0.20270101 | all | Vim plugin: rhubarb.vim: GitHub extension for fugitive.vim |
| `vim-rooter` | 0.0.20270101 | all | Vim plugin: Changes Vim working directory to project root. |
| `vim-rsi` | 0.0.20270101 | all | Vim plugin: rsi.vim: Readline style insertion |
| `vim-ruby` | 0.0.20270101 | all | Vim plugin: Vim/Ruby Configuration Files |
| `vim-scriptease` | 0.0.20270101 | all | Vim plugin: scriptease.vim: A Vim plugin for Vim plugins |
| `vim-sensible` | 0.0.20270101 | all | Vim plugin: tpope/vim-sensible |
| `vim-seoul256` | 0.0.20270101 | all | Vim plugin: :deciduous_tree: Low-contrast Vim color scheme based on Seoul Colors |
| `vim-signify` | 0.0.20270101 | all | Vim plugin: mhinz/vim-signify |
| `vim-slash` | 0.0.20270101 | all | Vim plugin: Enhancing in-buffer search experience |
| `vim-sleuth` | 0.0.20270101 | all | Vim plugin: sleuth.vim: Heuristically set buffer options |
| `vim-slime` | 0.0.20270101 | all | Vim plugin: jpalardy/vim-slime |
| `vim-sneak` | 0.0.20270101 | all | Vim plugin: The missing motion for Vim :athletic_shoe: |
| `vim-snippets` | 0.0.20270101 | all | Vim plugin: vim-snipmate default snippets (Previously snipmate-snippets) |
| `vim-sonokai` | 0.0.20270101 | all | Vim plugin: High Contrast & Vivid Color Scheme based on Monokai Pro |
| `vim-speeddating` | 0.0.20270101 | all | Vim plugin: speeddating.vim: use CTRL-A/CTRL-X to increment dates, times, and more |
| `vim-startify` | 0.0.20270101 | all | Vim plugin: mhinz/vim-startify |
| `vim-surround` | 0.0.20270101 | all | Vim plugin: tpope/vim-surround |
| `vim-tabular` | 0.0.20270101 | all | Vim plugin: Vim script for text filtering and alignment |
| `vim-tbone` | 0.0.20270101 | all | Vim plugin: tbone.vim: tmux basics |
| `vim-terraform` | 0.0.20270101 | all | Vim plugin: basic vim/terraform integration |
| `vim-test` | 0.0.20270101 | all | Vim plugin: vim-test/vim-test |
| `vim-toml` | 0.0.20270101 | all | Vim plugin: Vim syntax for TOML |
| `vim-typescript` | 0.0.20270101 | all | Vim plugin: Typescript syntax files for Vim |
| `vim-ultisnips` | 0.0.20270101 | all | Vim plugin: UltiSnips - The ultimate snippet solution for Vim. Send pull requests to SirVer/ultisnips! |
| `vim-unimpaired` | 0.0.20270101 | all | Vim plugin: tpope/vim-unimpaired |
| `vim-vimtex` | 0.0.20270101 | all | Vim plugin: lervag/vimtex |
| `vim-vimwiki` | 0.0.20270101 | all | Vim plugin: Personal Wiki for Vim |
| `vim-vinegar` | 0.0.20270101 | all | Vim plugin: tpope/vim-vinegar |
| `vim-visual-multi` | 0.0.20270101 | all | Vim plugin: mg979/vim-visual-multi |
| `vim-which-key` | 0.0.20270101 | all | Vim plugin: liuchengxu/vim-which-key |
| `vim-yaml` | 0.0.20270101 | all | Vim plugin: Override vim syntax for yaml files |
| `vim-zenburn` | 0.0.20270101 | all | Vim plugin: Zenburn is a low-contrast color scheme for Vim. |

## Neovim plugins (101)

| Package | Version | Arch | Description |
|---|---|---|---|
| `catppuccin-nvim` | 0.0.20270101 | all | Neovim plugin: catppuccin/nvim |
| `conform-nvim` | 0.0.20270101 | all | Neovim plugin: stevearc/conform.nvim |
| `diffview-nvim` | 0.0.20270101 | all | Neovim plugin: sindrets/diffview.nvim |
| `gitsigns-nvim` | 0.0.20270101 | all | Neovim plugin: lewis6991/gitsigns.nvim |
| `kickstart-nvim` | 0.0.20270101 | all | Shell/developer script collection: nvim-lua/kickstart.nvim |
| `lazy-nvim` | 0.0.20270101 | all | Neovim plugin: folke/lazy.nvim |
| `lualine-nvim` | 0.0.20270101 | all | Neovim plugin: nvim-lualine/lualine.nvim |
| `neogit` | 0.0.20270101 | all | Neovim plugin: NeogitOrg/neogit |
| `nvim-aerial` | 0.0.20270101 | all | Neovim plugin: Neovim plugin for a code outline window |
| `nvim-alpha` | 0.0.20270101 | all | Neovim plugin: a lua powered greeter like vim-startify / dashboard-nvim |
| `nvim-astronvim` | 0.0.20270101 | all | Neovim plugin: AstroNvim is an aesthetic and feature-rich neovim config that is extensible and easy to use with a great set of plugins  |
| `nvim-autopairs` | 0.0.20270101 | all | Neovim plugin: windwp/nvim-autopairs |
| `nvim-barbecue` | 0.0.20270101 | all | Neovim plugin: Visual Studio Code inspired breadcrumbs plugin for the Neovim editor |
| `nvim-bqf` | 0.0.20270101 | all | Neovim plugin: Better quickfix window in Neovim, polish old quickfix window. |
| `nvim-bufferline` | 0.0.20270101 | all | Neovim plugin: A snazzy bufferline for Neovim |
| `nvim-cmp` | 0.0.20270101 | all | Neovim plugin: hrsh7th/nvim-cmp |
| `nvim-cmp-buffer` | 0.0.20270101 | all | Neovim plugin: nvim-cmp source for buffer words |
| `nvim-cmp-cmdline` | 0.0.20270101 | all | Neovim plugin: nvim-cmp source for vim's cmdline |
| `nvim-cmp-luasnip` | 0.0.20270101 | all | Neovim plugin: luasnip completion source for nvim-cmp |
| `nvim-cmp-nvim-lsp` | 0.0.20270101 | all | Neovim plugin: nvim-cmp source for neovim builtin LSP client |
| `nvim-cmp-path` | 0.0.20270101 | all | Neovim plugin: nvim-cmp source for path |
| `nvim-cmp-vsnip` | 0.0.20270101 | all | Neovim plugin: nvim-cmp source for vim-vsnip |
| `nvim-colorizer-lua` | 0.0.20270101 | all | Neovim plugin: The fastest Neovim colorizer. |
| `nvim-comment` | 0.0.20270101 | all | Neovim plugin: :brain: :muscle: // Smart and powerful comment plugin for neovim. Supports treesitter, dot repeat, left-right/up-down mo |
| `nvim-crates` | 0.0.20270101 | all | Neovim plugin: A neovim plugin that helps managing crates.io dependencies |
| `nvim-dap` | 0.0.20270101 | all | Neovim plugin: Debug Adapter Protocol client implementation for Neovim |
| `nvim-dap-ui` | 0.0.20270101 | all | Neovim plugin: A UI for nvim-dap |
| `nvim-dashboard` | 0.0.20270101 | all | Neovim plugin: vim dashboard |
| `nvim-dracula` | 0.0.20270101 | all | Neovim plugin: Dracula colorscheme for neovim written in Lua |
| `nvim-dressing` | 0.0.20270101 | all | Neovim plugin: Neovim plugin to improve the default vim.ui interfaces |
| `nvim-edgy` | 0.0.20270101 | all | Neovim plugin: Easily create and manage predefined window layouts, bringing a new edge to your workflow |
| `nvim-fidget` | 0.0.20270101 | all | Neovim plugin: 💫  Extensible UI for Neovim notifications and LSP progress messages. |
| `nvim-flash` | 0.0.20270101 | all | Neovim plugin: Navigate your code with search labels, enhanced character motions and Treesitter integration |
| `nvim-friendly-snippets` | 0.0.20270101 | all | Neovim plugin: Set of preconfigured snippets for different languages.  |
| `nvim-github-nvim-theme` | 0.0.20270101 | all | Neovim plugin: GitHub's Neovim themes  |
| `nvim-go` | 0.0.20270101 | all | Neovim plugin: G'day Nvimer, Joyful Gopher: Explore the Feature-Packed Go Plugin for Neovim |
| `nvim-gruvbox` | 0.0.20270101 | all | Neovim plugin: Lua port of the most famous vim colorscheme |
| `nvim-harpoon` | 0.0.20270101 | all | Neovim plugin: ThePrimeagen/harpoon |
| `nvim-illuminate` | 0.0.20270101 | all | Neovim plugin: illuminate.vim - (Neo)Vim plugin for automatically highlighting other uses of the word under the cursor using either LSP |
| `nvim-indent-blankline` | 0.0.20270101 | all | Neovim plugin: Indent guides  for Neovim |
| `nvim-kanagawa` | 0.0.20270101 | all | Neovim plugin: NeoVim dark colorscheme inspired by the colors of the famous painting by Katsushika Hokusai. |
| `nvim-lazydev` | 0.0.20270101 | all | Neovim plugin: Faster LuaLS setup for Neovim |
| `nvim-lazygit` | 0.0.20270101 | all | Neovim plugin: Plugin for calling lazygit from within neovim. |
| `nvim-lazyvim` | 0.0.20270101 | all | Neovim plugin: Neovim config for the lazy |
| `nvim-lazyvim-starter` | 0.0.20270101 | all | Neovim plugin: Starter template for LazyVim |
| `nvim-leap` | 0.0.20270101 | all | Neovim plugin: Neovim's answer to the mouse 🦘 |
| `nvim-lsp-signature` | 0.0.20270101 | all | Neovim plugin: LSP signature hint as you type |
| `nvim-lsp-status` | 0.0.20270101 | all | Neovim plugin: Utility functions for getting diagnostic status and progress messages from LSP servers, for use in the Neovim statusline |
| `nvim-lspconfig` | 0.0.20270101 | all | Neovim plugin: neovim/nvim-lspconfig |
| `nvim-lspkind` | 0.0.20270101 | all | Neovim plugin: VS Code–style pictograms for Neovim completion items |
| `nvim-lspsaga` | 0.0.20270101 | all | Neovim plugin: improve neovim lsp experience |
| `nvim-mason` | 0.0.20270101 | all | Neovim plugin: williamboman/mason.nvim |
| `nvim-mason-lspconfig` | 0.0.20270101 | all | Neovim plugin: williamboman/mason-lspconfig.nvim |
| `nvim-matchup` | 0.0.20270101 | all | Neovim plugin: vim match-up: even better % :facepunch: navigate and highlight matching words :facepunch: modern matchit and matchparen. |
| `nvim-material` | 0.0.20270101 | all | Neovim plugin: :trident: Material colorscheme for NeoVim written in Lua with built-in support for native LSP, TreeSitter and many more  |
| `nvim-mini` | 0.0.20270101 | all | Neovim plugin: echasnovski/mini.nvim |
| `nvim-navic` | 0.0.20270101 | all | Neovim plugin: Simple winbar/statusline plugin that shows your current code context |
| `nvim-neo-tree` | 0.0.20270101 | all | Neovim plugin: Neovim plugin to manage the file system and other tree like structures. |
| `nvim-neodev` | 0.0.20270101 | all | Neovim plugin: 💻  Neovim setup for init.lua and plugin development with full signature help, docs and completion for the nvim lua AP |
| `nvim-neotest` | 0.0.20270101 | all | Neovim plugin: An extensible framework for interacting with tests within NeoVim. |
| `nvim-nightfox` | 0.0.20270101 | all | Neovim plugin: 🦊A highly customizable theme for vim and neovim with support for lsp, treesitter and a variety of plugins. |
| `nvim-noice` | 0.0.20270101 | all | Neovim plugin: 💥 Highly experimental plugin that completely replaces the UI for messages, cmdline and the popupmenu. |
| `nvim-none-ls` | 0.0.20270101 | all | Neovim plugin: null-ls.nvim reloaded / Use Neovim as a language server to inject LSP diagnostics, code actions, and more via Lua. |
| `nvim-nord` | 0.0.20270101 | all | Neovim plugin: Neovim theme based off of the Nord Color Palette, written in lua with tree sitter support |
| `nvim-notify` | 0.0.20270101 | all | Neovim plugin: A fancy, configurable, notification manager for NeoVim |
| `nvim-nui` | 0.0.20270101 | all | Neovim plugin: UI Component Library for Neovim. |
| `nvim-nvchad` | 0.0.20270101 | all | Neovim plugin: Blazing fast Neovim framework providing solid defaults and a beautiful UI, enhancing your neovim experience. |
| `nvim-onedark` | 0.0.20270101 | all | Neovim plugin: One Dark & Light themes for Neovim, VS Code, Sublime Text and terminals. One Dark Classic: 6 styles, each with a light v |
| `nvim-onedarkpro` | 0.0.20270101 | all | Neovim plugin: 🎨 Atom's iconic One Dark theme. Cacheable, fully customisable, Tree-sitter and LSP semantic token support. Comes with |
| `nvim-oxocarbon` | 0.0.20270101 | all | Neovim plugin: A dark and light Neovim theme written in fennel, inspired by IBM Carbon. |
| `nvim-persistence` | 0.0.20270101 | all | Neovim plugin: 💾  Simple session management for Neovim |
| `nvim-popup` | 0.0.20270101 | all | Neovim plugin: [WIP] An implementation of the Popup API from vim in Neovim. Hope to upstream when complete |
| `nvim-project` | 0.0.20270101 | all | Neovim plugin: The superior project management solution for neovim. |
| `nvim-promise-async` | 0.0.20270101 | all | Neovim plugin: Promise & Async in Lua |
| `nvim-rose-pine` | 0.0.20270101 | all | Neovim plugin: Soho vibes for Neovim |
| `nvim-rustaceanvim` | 0.0.20270101 | all | Neovim plugin: 🦀 Supercharge your Rust experience in Neovim! A heavily modified fork of rust-tools.nvim |
| `nvim-sandwich` | 0.0.20270101 | all | Neovim plugin: Set of operators and textobjects to search/select/edit sandwiched texts. |
| `nvim-snacks` | 0.0.20270101 | all | Neovim plugin: 🍿 A collection of QoL plugins for Neovim |
| `nvim-spectre` | 0.0.20270101 | all | Neovim plugin: Find the enemy and replace them with dark power. |
| `nvim-surround` | 0.0.20270101 | all | Neovim plugin: Add/change/delete surrounding delimiter pairs with ease. Written with :heart: in Lua. |
| `nvim-telescope-file-browser` | 0.0.20270101 | all | Neovim plugin: File Browser extension for telescope.nvim |
| `nvim-telescope-ui-select` | 0.0.20270101 | all | Neovim plugin: nvim-telescope/telescope-ui-select.nvim |
| `nvim-todo-comments` | 0.0.20270101 | all | Neovim plugin: ✅  Highlight, list and search todo comments in your projects |
| `nvim-tree-lua` | 0.0.20270101 | all | Neovim plugin: nvim-tree/nvim-tree.lua |
| `nvim-treesitter` | 0.0.20270101 | all | Neovim plugin: nvim-treesitter/nvim-treesitter |
| `nvim-treesitter-context` | 0.0.20270101 | all | Neovim plugin: Show code context |
| `nvim-treesitter-textobjects` | 0.0.20270101 | all | Neovim plugin: nvim-treesitter/nvim-treesitter-textobjects |
| `nvim-ts-autotag` | 0.0.20270101 | all | Neovim plugin: Use treesitter to auto close and auto rename html tag |
| `nvim-ts-context-commentstring` | 0.0.20270101 | all | Neovim plugin: Neovim treesitter plugin for setting the commentstring based on the cursor location in a file. |
| `nvim-twilight` | 0.0.20270101 | all | Neovim plugin: 🌅  Twilight is a Lua plugin for Neovim 0.5 that dims inactive portions of the code you're editing using TreeSitter. |
| `nvim-ufo` | 0.0.20270101 | all | Neovim plugin: Not UFO in the sky, but an ultra fold in Neovim. |
| `nvim-vim-vsnip` | 0.0.20270101 | all | Neovim plugin: Snippet plugin for vim/nvim that supports LSP/VSCode's snippet format. |
| `nvim-web-devicons` | 0.0.20270101 | all | Neovim plugin: Provides Nerd Font icons (glyphs) for use by neovim plugins |
| `nvim-zen-mode` | 0.0.20270101 | all | Neovim plugin: 🧘  Distraction-free coding for Neovim |
| `oil-nvim` | 0.0.20270101 | all | Neovim plugin: stevearc/oil.nvim |
| `plenary-nvim` | 0.0.20270101 | all | Neovim plugin: nvim-lua/plenary.nvim |
| `telescope-nvim` | 0.0.20270101 | all | Neovim plugin: nvim-telescope/telescope.nvim |
| `toggleterm-nvim` | 0.0.20270101 | all | Neovim plugin: akinsho/toggleterm.nvim |
| `tokyonight-nvim` | 0.0.20270101 | all | Neovim plugin: folke/tokyonight.nvim |
| `trouble-nvim` | 0.0.20270101 | all | Neovim plugin: folke/trouble.nvim |
| `which-key-nvim` | 0.0.20270101 | all | Neovim plugin: folke/which-key.nvim |

## Shell and developer scripts (21)

| Package | Version | Arch | Description |
|---|---|---|---|
| `asdf` | 0.0.20270101 | all | Shell/developer script collection: asdf-vm/asdf |
| `base16-shell` | 0.0.20270101 | all | Shell/developer script collection: tinted-theming/base16-shell |
| `bash-git-prompt` | 0.0.20270101 | all | Shell/developer script collection: magicmonty/bash-git-prompt |
| `bash-it` | 0.0.20270101 | all | Shell/developer script collection: Bash-it/bash-it |
| `bats-core` | 0.0.20270101 | all | Shell/developer script collection: bats-core/bats-core |
| `cheatsheets` | 0.0.20270101 | all | Shell/developer script collection: cheat/cheatsheets |
| `diff-so-fancy` | 0.0.20270101 | all | Shell/developer script collection: so-fancy/diff-so-fancy |
| `fzf-git` | 0.0.20270101 | all | Shell/developer script collection: junegunn/fzf-git.sh |
| `git-extras` | 0.0.20270101 | all | Shell/developer script collection: tj/git-extras |
| `goenv` | 0.0.20270101 | all | Shell/developer script collection: go-nv/goenv |
| `liquidprompt` | 0.0.20270101 | all | Shell/developer script collection: liquidprompt/liquidprompt |
| `nodenv` | 0.0.20270101 | all | Shell/developer script collection: nodenv/nodenv |
| `nvm` | 0.0.20270101 | all | Shell/developer script collection: nvm-sh/nvm |
| `ohmybash` | 0.0.20270101 | all | Shell/developer script collection: ohmybash/oh-my-bash |
| `ohmyzsh` | 0.0.20270101 | all | Shell/developer script collection: ohmyzsh/ohmyzsh |
| `pfetch` | 0.0.20270101 | all | Shell/developer script collection: dylanaraps/pfetch |
| `pyenv` | 0.0.20270101 | all | Shell/developer script collection: pyenv/pyenv |
| `rbenv` | 0.0.20270101 | all | Shell/developer script collection: rbenv/rbenv |
| `ruby-build` | 0.0.20270101 | all | Shell/developer script collection: rbenv/ruby-build |
| `screenfetch` | 0.0.20270101 | all | Shell/developer script collection: KittyKatt/screenFetch |
| `tfenv` | 0.0.20270101 | all | Shell/developer script collection: tfutils/tfenv |

## Fish plugins (12)

| Package | Version | Arch | Description |
|---|---|---|---|
| `fish-abbreviation-tips` | 0.0.20270101 | all | Fish plugin: 💡 Help you remembering your abbreviations |
| `fish-autopair` | 0.0.20270101 | all | Fish plugin: Close brackets and quotes as you type in the Fish command line│ |
| `fish-bass` | 0.0.20270101 | all | Fish plugin: Make Bash utilities usable in Fish shell |
| `fish-done` | 0.0.20270101 | all | Fish plugin: A fish-shell package to automatically receive notifications when long processes finish. |
| `fish-fisher` | 0.0.20270101 | all | Fish plugin: A plugin manager for Fish |
| `fish-fzf` | 0.0.20270101 | all | Fish plugin: 🔍🐟 Fzf plugin for Fish |
| `fish-nvm` | 0.0.20270101 | all | Fish plugin: A Node version manager for Fish |
| `fish-oh-my-fish` | 0.0.20270101 | all | Fish plugin: The Fish Shell Framework |
| `fish-pisces` | 0.0.20270101 | all | Fish plugin: ♓️ Fish shell plugin that helps you to work with paired symbols in the command line |
| `fish-puffer` | 0.0.20270101 | all | Fish plugin: 🐡 Text Expansions for Fish |
| `fish-tide` | 0.0.20270101 | all | Fish plugin: 🌊 The ultimate Fish prompt. |
| `fish-z` | 0.0.20270101 | all | Fish plugin: Pure-fish z directory jumping |

## Bash plugins (8)

| Package | Version | Arch | Description |
|---|---|---|---|
| `bash-anyenv` | 0.0.20270101 | all | Bash plugin: riywo/anyenv |
| `bash-bats-assert` | 0.0.20270101 | all | Bash plugin: Common assertions for Bats |
| `bash-bats-file` | 0.0.20270101 | all | Bash plugin: Common filesystem assertions for Bats |
| `bash-bats-support` | 0.0.20270101 | all | Bash plugin: Supporting library for Bats test helpers |
| `bash-complete-alias` | 0.0.20270101 | all | Bash plugin: automagical shell alias completion; |
| `bash-completion` | 0.0.20270101 | all | Bash plugin: Programmable completion functions for bash |
| `bash-jenv` | 0.0.20270101 | all | Bash plugin: Manage your Java environment  |
| `bash-preexec` | 0.0.20270101 | all | Bash plugin: ⚡ preexec and precmd functions for Bash just like Zsh.  |

## Terminal and desktop themes (77)

| Package | Version | Arch | Description |
|---|---|---|---|
| `alacritty-theme` | 0.0.20270101 | all | Theme: Collection of Alacritty color schemes |
| `catppuccin-alacritty` | 0.0.20270101 | all | Theme: 🌴 Soothing pastel theme for Alacritty |
| `catppuccin-bat` | 0.0.20270101 | all | Theme: 🦇️ Soothing pastel theme for Bat |
| `catppuccin-bottom` | 0.0.20270101 | all | Theme: 🥺 Soothing pastel theme for bottom |
| `catppuccin-btop` | 0.0.20270101 | all | Theme: 🧙‍♂️ Soothing pastel theme for btop |
| `catppuccin-cava` | 0.0.20270101 | all | Theme: 📢 Soothing pastel theme for Cava |
| `catppuccin-delta` | 0.0.20270101 | all | Theme: ➕ Soothing pastel theme for delta |
| `catppuccin-dunst` | 0.0.20270101 | all | Theme: 🐤 Soothing pastel theme for Dunst |
| `catppuccin-emacs` | 0.0.20270101 | all | Theme: 🍄 Soothing pastel theme for Emacs |
| `catppuccin-fish` | 0.0.20270101 | all | Theme: 🐟 Soothing pastel theme for the Fish Shell |
| `catppuccin-foot` | 0.0.20270101 | all | Theme: 🦶 Soothing pastel theme for Foot |
| `catppuccin-fzf` | 0.0.20270101 | all | Theme: 🧨 Soothing pastel theme for fzf |
| `catppuccin-ghostty` | 0.0.20270101 | all | Theme: 👻 Soothing pastel theme for Ghostty |
| `catppuccin-gnome-terminal` | 0.0.20270101 | all | Theme: 🧝‍♂️ Soothing pastel theme for Gnome Terminal |
| `catppuccin-grub` | 0.0.20270101 | all | Theme: 🌕 Soothing pastel theme for Grub2 & Ventoy |
| `catppuccin-helix` | 0.0.20270101 | all | Theme: ➿ Soothing pastel theme for Helix! |
| `catppuccin-hyprland` | 0.0.20270101 | all | Theme: 🌻 Soothing pastel theme for Hyprland |
| `catppuccin-i3` | 0.0.20270101 | all | Theme: 🌻 Soothing pastel themes for i3 & sway |
| `catppuccin-k9s` | 0.0.20270101 | all | Theme: 🐶 Soothing pastel theme for k9s |
| `catppuccin-kitty` | 0.0.20270101 | all | Theme: 😽 Soothing pastel theme for Kitty |
| `catppuccin-konsole` | 0.0.20270101 | all | Theme: 🦚 Soothing pastel theme for Konsole |
| `catppuccin-lazygit` | 0.0.20270101 | all | Theme: 🍴 Soothing pastel theme for Lazygit |
| `catppuccin-mako` | 0.0.20270101 | all | Theme: 👘 Soothing pastel theme for Mako |
| `catppuccin-micro` | 0.0.20270101 | all | Theme: 📝 Soothing pastel theme for micro |
| `catppuccin-mpv` | 0.0.20270101 | all | Theme: 📼 Soothing pastel theme for mpv |
| `catppuccin-plymouth` | 0.0.20270101 | all | Theme: 🚗 Soothing pastel theme for Plymouth |
| `catppuccin-polybar` | 0.0.20270101 | all | Theme: 📏 Soothing pastel theme for Polybar |
| `catppuccin-rofi` | 0.0.20270101 | all | Theme: 🦂 Soothing pastel theme for Rofi |
| `catppuccin-starship` | 0.0.20270101 | all | Theme: 🚀 Soothing pastel theme for Starship |
| `catppuccin-sway` | 0.0.20270101 | all | Theme: catppuccin/sway |
| `catppuccin-terminator` | 0.0.20270101 | all | Theme: 🦣 Soothing pastel theme for Terminator |
| `catppuccin-tilix` | 0.0.20270101 | all | Theme: 🌚 Soothing pastel theme for Tilix |
| `catppuccin-waybar` | 0.0.20270101 | all | Theme: 📏 Soothing pastel theme for Waybar |
| `catppuccin-wezterm` | 0.0.20270101 | all | Theme: :shell: Soothing pastel theme for WezTerm |
| `catppuccin-xresources` | 0.0.20270101 | all | Theme: 🐦 Soothing pastel theme for Xresources |
| `catppuccin-yazi` | 0.0.20270101 | all | Theme: 🐥 Soothing pastel theme for Yazi |
| `catppuccin-zellij` | 0.0.20270101 | all | Theme: 🐙 Soothing pastel theme for Zellij |
| `catppuccin-zsh-syntax-highlighting` | 0.0.20270101 | all | Theme: 🪗 Soothing pastel theme for zsh-syntax-highlighting |
| `dexpota-kitty-themes` | 0.0.20270101 | all | Theme: A collection of themes for kitty terminal 😻 |
| `dracula-alacritty` | 0.0.20270101 | all | Theme: 🧛🏻‍♂️ Dark theme for Alacritty |
| `dracula-fish` | 0.0.20270101 | all | Theme: 🧛🏻‍♂️ Dark theme for fish |
| `dracula-foot` | 0.0.20270101 | all | Theme: 🧛🏻‍♂️ Dark theme for foot terminal |
| `dracula-fzf` | 0.0.20270101 | all | Theme: 🧛🏻‍♂️ Dark theme for FZF |
| `dracula-i3` | 0.0.20270101 | all | Theme: 🧛🏻‍♂️ Dark theme for i3 |
| `dracula-kitty` | 0.0.20270101 | all | Theme: 🧛🏻‍♂️ Dark theme for kitty |
| `dracula-konsole` | 0.0.20270101 | all | Theme: 🧛🏻‍♂️ Dark theme for Konsole |
| `dracula-lazygit` | 0.0.20270101 | all | Theme: 🧛🏻‍♂️ Dark theme for lazygit |
| `dracula-polybar` | 0.0.20270101 | all | Theme: 🧛🏻‍♂️ Dark theme for Polybar |
| `dracula-rofi` | 0.0.20270101 | all | Theme: 🧛🏻‍♂️ Dark theme for rofi |
| `dracula-starship` | 0.0.20270101 | all | Theme: 🧛🏻‍♂️ Dark theme for Starship |
| `dracula-terminator` | 0.0.20270101 | all | Theme: 🧛🏻‍♂️ Dark theme for Terminator |
| `dracula-tilix` | 0.0.20270101 | all | Theme: 🧛🏻‍♂️ Dark theme for Tilix |
| `dracula-wezterm` | 0.0.20270101 | all | Theme: 🧛🏻‍♂️ Dark theme for WezTerm |
| `dracula-xresources` | 0.0.20270101 | all | Theme: 🧛🏻‍♂️ Dark theme for Xresources (xterm, (u)rxvt, and other X11 applications) |
| `dracula-zsh-syntax-highlighting` | 0.0.20270101 | all | Theme: 🧛🏻‍♂️ Dark theme for zsh-syntax-highlighting |
| `gogh-co-gogh` | 0.0.20270101 | all | Theme: Color schemes for terminal emulators on Linux and macOS, including GNOME Terminal, Konsole, Alacritty, kitty, Ghostty, W |
| `morhetz-gruvbox-contrib` | 0.0.20270101 | all | Theme: Ports of the gruvbox colorscheme |
| `nordtheme-alacritty` | 0.0.20270101 | all | Theme: An arctic, north-bluish clean and elegant Alacritty color scheme. |
| `nordtheme-dircolors` | 0.0.20270101 | all | Theme: An arctic, north-bluish clean and elegant dircolors theme. |
| `nordtheme-gnome-terminal` | 0.0.20270101 | all | Theme: An arctic, north-bluish clean and elegant GNOME Terminal color theme. |
| `nordtheme-konsole` | 0.0.20270101 | all | Theme: An arctic, north-bluish clean and elegant Konsole color scheme. |
| `nordtheme-tilix` | 0.0.20270101 | all | Theme: An arctic, north-bluish clean and elegant Tilix color scheme. |
| `nordtheme-xresources` | 0.0.20270101 | all | Theme: An arctic, north-bluish clean and elegant Xresources color theme. |
| `rose-pine-alacritty` | 0.0.20270101 | all | Theme: Soho vibes for Alacritty |
| `rose-pine-btop` | 0.0.20270101 | all | Theme: Soho vibes for btop |
| `rose-pine-foot` | 0.0.20270101 | all | Theme: Soho vibes for foot |
| `rose-pine-fzf` | 0.0.20270101 | all | Theme: Soho vibes for fzf |
| `rose-pine-ghostty` | 0.0.20270101 | all | Theme: Soho vibes for Ghostty |
| `rose-pine-i3` | 0.0.20270101 | all | Theme: Soho vibes for i3 |
| `rose-pine-kitty` | 0.0.20270101 | all | Theme: Soho vibes for kitty |
| `rose-pine-lazygit` | 0.0.20270101 | all | Theme: Soho vibes for lazygit |
| `rose-pine-polybar` | 0.0.20270101 | all | Theme: Soho vibes for Polybar |
| `rose-pine-rofi` | 0.0.20270101 | all | Theme: Soho vibes for Rofi |
| `rose-pine-starship` | 0.0.20270101 | all | Theme: Soho vibes for Starship |
| `rose-pine-tmux` | 0.0.20270101 | all | Theme: Soho vibes for tmux |
| `rose-pine-waybar` | 0.0.20270101 | all | Theme: Soho vibes for Waybar |
| `tinted-theming-schemes` | 0.0.20270101 | all | Theme: A common location to store all color scheme data for the Tinted theming project |

## Developer scripts and tools (15)

| Package | Version | Arch | Description |
|---|---|---|---|
| `autojump` | 0.0.20270101 | all | Script collection: A cd command that learns - easily navigate directories from the command line |
| `fasd` | 0.0.20270101 | all | Script collection: Command-line productivity booster, offers quick access to files and directories, inspired by autojump, z and v. |
| `fff` | 0.0.20270101 | all | Script collection: 📁 A simple file manager written in bash. |
| `git-secrets` | 0.0.20270101 | all | Script collection: Prevents you from committing secrets and credentials into git repositories |
| `neofetch` | 0.0.20270101 | all | Script collection: 🖼️  A command-line system information tool written in bash 3.2+ |
| `node-build` | 0.0.20270101 | all | Script collection: A tool to download, compile, and install Node on Unix-like systems. |
| `pash` | 0.0.20270101 | all | Script collection: 🔒 A simple password manager using GPG written in POSIX sh. |
| `pure-sh-bible` | 0.0.20270101 | all | Script collection: 📖 A collection of pure POSIX sh alternatives to external processes. |
| `pyenv-virtualenv` | 0.0.20270101 | all | Script collection: a pyenv plugin to manage virtualenv (a.k.a. python-virtualenv) |
| `rupa-z` | 0.0.20270101 | all | Script collection: z - jump around |
| `sdkman-cli` | 0.0.20270101 | all | Script collection: The SDKMAN! Command Line Interface |
| `shellspec` | 0.0.20270101 | all | Script collection: A full-featured BDD unit testing framework for bash, ksh, zsh, dash and all POSIX shells |
| `shunit2` | 0.0.20270101 | all | Script collection: shUnit2 is a xUnit based unit test framework for Bourne based shell scripts. |
| `tj-n` | 0.0.20270101 | all | Script collection: Node version management |
| `z-lua` | 0.0.20270101 | all | Script collection: :zap: A new cd command that helps you navigate faster by learning your habits. |

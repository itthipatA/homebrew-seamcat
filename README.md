SEAMCAT-RUST (unofficial modified version — see README notice in the repo)

INSTALL (Homebrew, macOS/Linux):
  brew tap itthipatA/seamcat
  brew install seamcat-rust
  seamcat-rust            # start; UI at http://127.0.0.1:8791
  seamcat-rust update     # update to the latest version
  brew uninstall seamcat-rust

INSTALL (Scoop, Windows):
  scoop bucket add seamcat https://github.com/itthipatA/seamcat-rust
  scoop install seamcat-rust
  seamcat-rust            # or seamcat-rust.cmd

MANUAL (no package manager): unzip this package anywhere, then run
bin/seamcat-rust (macOS/Linux) or bin\seamcat-rust.cmd (Windows).
The launcher sets SEAMCAT_WEB_DIR and SEAMCAT_WORKSPACE_DIR for you.
Your own .sws files: put them in the workspace/ folder next to this
file; updates never touch that folder.

Stop the server with Ctrl-C. Settings: SEAMCAT_PORT (default 8791).

# Homebrew formula for seamcat-rust (tap: itthipatA/seamcat).
# Source-build formula: clones the private repo at the release tag using the
# user's own GitHub credentials (gh/git credential helper), builds in
# Homebrew's isolated build dir (cleaned up afterwards — no target/ left in
# the Cellar), and installs bin + web + workspace into libexec with a
# `seamcat-rust` wrapper on PATH.
class SeamcatRust < Formula
  desc "SEAMCAT Monte Carlo interference study server (unofficial Rust port)"
  homepage "https://github.com/itthipatA/seamcat-rust"
  url "https://github.com/itthipatA/seamcat-rust.git", tag: "v0.1.0", revision: "0516f9964a8f500fa214802164369f52ef6d5b13"
  license "SEE LICENSE IN README.md"
  depends_on "rust" => :build

  def install
    system "cargo", "build", "--release", "-p", "seamcat-server"
    libexec.mkpath
    (libexec/"bin").mkpath
    (libexec/"bin").install "target/release/seamcat-server"
    # Wrapper lives next to the binary so it resolves web/workspace siblings.
    (libexec/"bin/seamcat-rust").write <<~SH
      #!/bin/sh
      set -eu
      ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
      if [ -z "${SEAMCAT_WEB_DIR:-}" ]; then export SEAMCAT_WEB_DIR="$ROOT/web"; fi
      if [ -z "${SEAMCAT_WORKSPACE_DIR:-}" ]; then export SEAMCAT_WORKSPACE_DIR="$ROOT/workspace"; fi
      case "${1:-}" in
        update)
          if command -v brew >/dev/null 2>&1; then brew update && brew upgrade seamcat-rust; else echo "brew not found" >&2; exit 1; fi ;;
        --version) echo "seamcat-rust #{version}" ;;
        --help) echo "seamcat-rust #{version} — start: seamcat-rust | update: seamcat-rust update | stop: Ctrl-C" ;;
        "") exec "$ROOT/bin/seamcat-server" ;;
        *) echo "Unknown command: $1" >&2; exit 2 ;;
      esac
    SH
    chmod 0755, libexec/"bin/seamcat-rust"
    (libexec/"web").mkpath
    (libexec/"web").install Dir["apps/web/*"]
    (libexec/"workspace").mkpath
    (libexec/"workspace").install Dir["crates/seamcat-persistence/tests/fixtures/*.sws"]
    (libexec/"VERSION").write "#{version}\n"
    (bin/"seamcat-rust").write <<~SH
      #!/bin/sh
      exec "#{libexec}/bin/seamcat-rust" "$@"
    SH
    chmod 0755, bin/"seamcat-rust"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/seamcat-rust --version")
  end
end

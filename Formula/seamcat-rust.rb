# Homebrew formula for seamcat-rust (public tap: itthipatA/seamcat).
# Binary-distribution formula: downloads the release tarball from the public
# seamcat-rust-releases repo — no source build, no Rust toolchain needed.
class SeamcatRust < Formula
  desc "SEAMCAT Monte Carlo interference study server (unofficial Rust port)"
  homepage "https://github.com/itthipatA/seamcat-rust-releases"
  version "0.1.0"
  license :cannot_represent

  url "https://github.com/itthipatA/seamcat-rust-releases/releases/download/v0.1.0/seamcat-rust-v0.1.0-macos-arm64.tar.gz"
  sha256 "053a179b3f329f24c15c5ff7666bc5d0103f4d36428ab7ee3382bfbd13b56bb0"

  on_intel do
    url "https://github.com/itthipatA/seamcat-rust-releases/releases/download/v0.1.0/seamcat-rust-v0.1.0-macos-x64.tar.gz"
    sha256 "fc43466739e31d5514c130f4fdc3a4b26829c88c77e5f6a421253963a28418de"
  end

  on_linux do
    on_intel do
      url "https://github.com/itthipatA/seamcat-rust-releases/releases/download/v0.1.0/seamcat-rust-v0.1.0-linux-x64.tar.gz"
      sha256 "dacc6618ae2debd974cbcb76603a80dfa4c1c72003eef892a5076532da922417"
    end
  end

  def install
    libexec.mkpath
    (libexec/"bin").mkpath
    (libexec/"bin").install "bin/seamcat-server"
    (libexec/"bin/seamcat-rust").install "bin/seamcat-rust"
    chmod 0755, libexec/"bin/seamcat-rust"
    libexec.install "web"
    libexec.install "workspace"
    libexec.install "VERSION"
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

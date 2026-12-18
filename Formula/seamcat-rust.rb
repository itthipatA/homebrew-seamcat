# Homebrew formula for seamcat-rust (public tap: itthipatA/seamcat).
# Binary-distribution formula: downloads the release tarball from the public
# seamcat-rust-releases repo — no source build, no Rust toolchain needed.
class SeamcatRust < Formula
  desc "SEAMCAT Monte Carlo interference study server (unofficial Rust port)"
  homepage "https://github.com/itthipatA/seamcat-rust-releases"
  version "0.1.0"
  license :cannot_represent

  url "https://github.com/itthipatA/seamcat-rust-releases/releases/download/v0.1.0/seamcat-rust-v0.1.0-macos-arm64.tar.gz"
  sha256 "4b44fd84156a139d518a7cd3fb5dd402564ba932503e35778f87ffb0fdc37423"

  on_intel do
    url "https://github.com/itthipatA/seamcat-rust-releases/releases/download/v0.1.0/seamcat-rust-v0.1.0-macos-x64.tar.gz"
    sha256 "67cc2fa77ec1b92b8e9fa871aedfd37ad129463526cbbb89871a896e0fa1d192"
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

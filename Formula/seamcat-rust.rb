# Homebrew formula for seamcat-rust (public tap: itthipatA/seamcat).
# Binary-distribution formula: downloads the release tarball from the public
# seamcat-rust-releases repo — no source build, no Rust toolchain needed.
class SeamcatRust < Formula
  desc "SEAMCAT Monte Carlo interference study server (unofficial Rust port)"
  homepage "https://github.com/itthipatA/seamcat-rust-releases"
  version "0.1.0"
  license :cannot_represent

  url "https://github.com/itthipatA/seamcat-rust-releases/releases/download/v0.1.0/seamcat-rust-v0.1.0-macos-arm64.tar.gz"
  sha256 "01f66a2240b2afc0d34a60cf411cd565868ca0e7bd54d1cf970919a2b824d6e3"

  on_intel do
    url "https://github.com/itthipatA/seamcat-rust-releases/releases/download/v0.1.0/seamcat-rust-v0.1.0-macos-x64.tar.gz"
    sha256 "1ba7012a6a178bb0c117d03a84867fdf8219fb3dad2263822596f92025927dc6"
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

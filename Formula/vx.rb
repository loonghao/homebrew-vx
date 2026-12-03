class Vx < Formula
  desc "Universal Development Tool Manager"
  homepage "https://github.com/vx-org/vx"
  version "0.9.39"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vx-org/vx/releases/download/v0.9.39/vx-aarch64-apple-darwin.tar.gz"
      sha256 "91ca7d31b05c92e74ed58e3a78df18b63cecd253b238a7f7a0d9d93ee60f1d78"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vx-org/vx/releases/download/v0.9.39/vx-x86_64-apple-darwin.tar.gz"
      sha256 "dda2dcc845ab3e7abc7dc4681f2fbc7a304b5d27950d0ffcab765639ac1415d2"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/vx-org/vx/releases/download/v0.9.39/vx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ab7a19a746334a2706a1d5a3148dd105286b688077553a006bc5981528fb4e3c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vx-org/vx/releases/download/v0.9.39/vx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7457c89393d2eb7165a1642c92fdbfa46b0c747f40e5ef01eb8c88fa5d1cb625"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-pc-windows-gnu":              {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "vx"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "vx"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "vx"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "vx"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end

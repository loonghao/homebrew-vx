class Vx < Formula
  desc "Universal Development Tool Manager"
  homepage "https://github.com/vx-org/vx"
  version "0.9.42"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vx-org/vx/releases/download/v0.9.42/vx-aarch64-apple-darwin.tar.gz"
      sha256 "eda60847b737a490ea456c94b24983a7144bb849519185866b6bbe8995973317"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vx-org/vx/releases/download/v0.9.42/vx-x86_64-apple-darwin.tar.gz"
      sha256 "a5e97e8420417bd1875c6ffcd54a916571c85ddf56b8669af7731814e38df788"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/vx-org/vx/releases/download/v0.9.42/vx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cd2e56289d1816296f522e5f319a8a6dbf2bbe4b84b510e575533fd8516100bb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vx-org/vx/releases/download/v0.9.42/vx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "22b120184c89257cf457290d08537025d57b5fdcf68cabc22f0777ea99dd5635"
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

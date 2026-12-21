class Vx < Formula
  desc "Universal Development Tool Manager"
  homepage "https://github.com/vx-org/vx"
  version "0.9.41"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vx-org/vx/releases/download/v0.9.41/vx-aarch64-apple-darwin.tar.gz"
      sha256 "46aeee8875c4e14c2be02862f738287f053ddd9210d92fa7abd5024a57056e9b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vx-org/vx/releases/download/v0.9.41/vx-x86_64-apple-darwin.tar.gz"
      sha256 "e7fb7bd6b95ad1adb7ab09b0003638daed14adeab429aa7c57343b6e39c2044e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/vx-org/vx/releases/download/v0.9.41/vx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2251bf05df6b4c4320c76ab0433fd7681fc1bce27aae6bde4dfc7a2447282e6c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vx-org/vx/releases/download/v0.9.41/vx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7ee84b0d4235fadcf810b1fd80f21e55aa587d47f7d453e25047c5535016b2fd"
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

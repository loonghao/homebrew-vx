class Vx < Formula
  desc "Universal Development Tool Manager"
  homepage "https://github.com/vx-org/vx"
  version "0.9.40"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vx-org/vx/releases/download/v0.9.40/vx-aarch64-apple-darwin.tar.gz"
      sha256 "26edecc026cbf215c9f242fa8f7c8b851a33f762d1836d6abd348778c0c04069"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vx-org/vx/releases/download/v0.9.40/vx-x86_64-apple-darwin.tar.gz"
      sha256 "9e1af5db5cc43e5f05697e093b51cd87f91646c7cd28d08d53161b7e1d012be1"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/vx-org/vx/releases/download/v0.9.40/vx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bf0b785c0d81f4afbd0c9be7b139b4fdb587ad9ec109ca92b015ee4ee9c31e9a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vx-org/vx/releases/download/v0.9.40/vx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "074af453392263076d7183913777c2117d07efe38065734c8c697a139c5c969f"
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

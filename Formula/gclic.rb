class Gclic < Formula
  desc "A git TUI: staging, a branch graph, comparisons and reviews, in the terminal or beside the code in Neovim"
  homepage "https://github.com/chuan97/gclic"
  version "0.10.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/chuan97/gclic/releases/download/v0.10.2/gclic-aarch64-apple-darwin.tar.gz"
      sha256 "42992a3b9d097217dc504282dbdfb3a8e74db55a8e99d350435bf91c2ff59638"
    end
    if Hardware::CPU.intel?
      url "https://github.com/chuan97/gclic/releases/download/v0.10.2/gclic-x86_64-apple-darwin.tar.gz"
      sha256 "0b05c4a77ac009cf5fdb11e3d8b71b43994032d01c17a2659e03aa145b407188"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/chuan97/gclic/releases/download/v0.10.2/gclic-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e18365158acd3f08dc99e5c18652e8e1f89bb3e6dfcd56a5e843b67ae2bf33e1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/chuan97/gclic/releases/download/v0.10.2/gclic-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "584d0825584956e39851a3e4cc7dfec510a5f081c9d5be7bd36c5ee36fb8b471"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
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
      bin.install "gclic"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "gclic"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "gclic"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "gclic"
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

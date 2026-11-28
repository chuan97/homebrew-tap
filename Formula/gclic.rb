class Gclic < Formula
  desc "A git TUI: staging, a branch graph, comparisons and reviews, in the terminal or beside the code in Neovim"
  homepage "https://github.com/chuan97/gclic"
  version "0.8.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/chuan97/gclic/releases/download/v0.8.0/gclic-aarch64-apple-darwin.tar.gz"
      sha256 "8a697b456e3a7fd6b463e3218c7e6ba0d029b39e972697bfa3666065ae784227"
    end
    if Hardware::CPU.intel?
      url "https://github.com/chuan97/gclic/releases/download/v0.8.0/gclic-x86_64-apple-darwin.tar.gz"
      sha256 "369f629e79d4fac30d11c949ab1c99933d1f15732f7ba74844bd3ead2af0ae69"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/chuan97/gclic/releases/download/v0.8.0/gclic-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dcb9bfa3d81ef92a8d0fdc3dc0abe0b7ff03f2858ab0be5ca9bd762925f8264f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/chuan97/gclic/releases/download/v0.8.0/gclic-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ac308211deb654fa23747258cd48fb3e18eaad6ddb6b8abaaa46a4eb785f9396"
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

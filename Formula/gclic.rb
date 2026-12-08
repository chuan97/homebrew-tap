class Gclic < Formula
  desc "A git TUI: staging, a branch graph, comparisons and reviews, in the terminal or beside the code in Neovim"
  homepage "https://github.com/chuan97/gclic"
  version "0.11.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/chuan97/gclic/releases/download/v0.11.0/gclic-aarch64-apple-darwin.tar.gz"
      sha256 "68f4ad3b7f86c7d05c6cbd4fdc184caeb67a9cb64b6bc58b6e8b39d3beb21bca"
    end
    if Hardware::CPU.intel?
      url "https://github.com/chuan97/gclic/releases/download/v0.11.0/gclic-x86_64-apple-darwin.tar.gz"
      sha256 "4473b3062821c85915aeb7062103f17671004d2a8096eb35616457c73bafc9f3"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/chuan97/gclic/releases/download/v0.11.0/gclic-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f84add0c91e24f1f9a8853c4485e4f3346ca117738f1bfa96f094859aac4d1ee"
    end
    if Hardware::CPU.intel?
      url "https://github.com/chuan97/gclic/releases/download/v0.11.0/gclic-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1a93437062f54af5f1a7be7994120f2e7e3a6d3eecdbad2179f71b58a1de05e4"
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

class Gclic < Formula
  desc "A git TUI: staging, a branch graph, comparisons and reviews, in the terminal or beside the code in Neovim"
  homepage "https://github.com/chuan97/gclic"
  version "0.9.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/chuan97/gclic/releases/download/v0.9.0/gclic-aarch64-apple-darwin.tar.gz"
      sha256 "4a6102ee6536927d2acb2d4fa91dbbc5d8422dce61f37316f102436cec44fed8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/chuan97/gclic/releases/download/v0.9.0/gclic-x86_64-apple-darwin.tar.gz"
      sha256 "fe1447fff08869f02b308a8e78d1bcc5d9d99a7f2639841a4a370dea34f24ff1"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/chuan97/gclic/releases/download/v0.9.0/gclic-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7d90bf69033cf055ff75027a7d477f18c1e78835e6ea178041f5067c5f5e089e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/chuan97/gclic/releases/download/v0.9.0/gclic-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d9a803426fcf6e3d90a4d65078c9ff1d91f90299683a3d67af9132bf26c97270"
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

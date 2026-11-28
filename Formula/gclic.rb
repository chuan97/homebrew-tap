class Gclic < Formula
  desc "A git TUI: staging, a branch graph, comparisons and reviews, in the terminal or beside the code in Neovim"
  homepage "https://github.com/chuan97/gclic"
  version "0.9.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/chuan97/gclic/releases/download/v0.9.2/gclic-aarch64-apple-darwin.tar.gz"
      sha256 "c2ba345ae7aef657eea7dea0921599526bbc98cf45aae5e6d4cf5c87e53a2bb2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/chuan97/gclic/releases/download/v0.9.2/gclic-x86_64-apple-darwin.tar.gz"
      sha256 "27c8b84329545c6fee0d461b7f498552ac7850f41e8c79c73f179de8c2d0b027"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/chuan97/gclic/releases/download/v0.9.2/gclic-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0f6cfeccd47c043d6229a119d5ead7f81845bb2058bc56c4d789e32b9f4b5b22"
    end
    if Hardware::CPU.intel?
      url "https://github.com/chuan97/gclic/releases/download/v0.9.2/gclic-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "78f8b62900c82174e0926898abc89b5a3e35f8c8d6af788e031193b4c32d0650"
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

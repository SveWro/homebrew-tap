class Heimr < Formula
  desc "Sync the setup of your Macs with a Git repository in both directions"
  homepage "https://heimr.sh"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/SveWro/heimr/releases/download/v0.3.0/heimr-aarch64-apple-darwin.tar.xz"
      sha256 "59060e4e4436d8d857a749e46f1ff073936a14b60b3c0d35c6bf9b144921eabb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/SveWro/heimr/releases/download/v0.3.0/heimr-x86_64-apple-darwin.tar.xz"
      sha256 "ed299d3f11283221d2170066a8a9b21d8220babcb1ce8e82bf55ee018c17351c"
    end
  end
  license "GPL-3.0-only"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "x86_64-apple-darwin":  {},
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
      bin.install "heimr"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "heimr"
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

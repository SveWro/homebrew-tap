class Heimr < Formula
  desc "Sync the setup of your Macs with a Git repository in both directions"
  homepage "https://heimr.sh"
  version "0.3.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/SveWro/heimr/releases/download/v0.3.1/heimr-aarch64-apple-darwin.tar.xz"
      sha256 "7343c4cefc09282c7173c72761f23e80357a331661dfdf649f539d697f4e8cba"
    end
    if Hardware::CPU.intel?
      url "https://github.com/SveWro/heimr/releases/download/v0.3.1/heimr-x86_64-apple-darwin.tar.xz"
      sha256 "e410a0eb8a6578fe7f4219f31b4e673fad37152679f30b40f0ba8e7604fad1da"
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

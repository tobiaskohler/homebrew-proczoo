class Proczoo < Formula
  desc "Your running processes as a living pixel-art zoo, in the terminal and in your AI chat."
  homepage "https://github.com/tobiaskohler/proczoo#readme"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/tobiaskohler/proczoo/releases/download/v0.1.0/proczoo-aarch64-apple-darwin.tar.xz"
      sha256 "3f0d7b2104413e1cfb0ef477ad3893e3cc259a215024310d907d2f8ac988805e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/tobiaskohler/proczoo/releases/download/v0.1.0/proczoo-x86_64-apple-darwin.tar.xz"
      sha256 "6d897ea506ada766f8c86e66eab210a73d8a87df389aebda9be61b64180a7a16"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/tobiaskohler/proczoo/releases/download/v0.1.0/proczoo-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "360a0dbb398041b10fb0144c4102b283938bcb5ae0ac34e0aa7c2ebd98820973"
    end
    if Hardware::CPU.intel?
      url "https://github.com/tobiaskohler/proczoo/releases/download/v0.1.0/proczoo-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f02edd3868d237027944c4f61f085e47ed88b83d4b25de64b4a74dce4095bed6"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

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
      bin.install "proczoo"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "proczoo"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "proczoo"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "proczoo"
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

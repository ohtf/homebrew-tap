class Clincalc < Formula
  desc "Open, auditable clinical calculators: a serde-only scoring engine plus the `clincalc` CLI and loopback REST API in one crate."
  homepage "https://ohtf.github.io/clincalc/"
  version "0.6.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ohtf/clincalc/releases/download/v0.6.1/clincalc-aarch64-apple-darwin.tar.xz"
      sha256 "52781c7a641e7dd0a5b4a51f87f531e22722a215966562508f4d7dae922932ba"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ohtf/clincalc/releases/download/v0.6.1/clincalc-x86_64-apple-darwin.tar.xz"
      sha256 "2424c07c67ac07df98325ecfd198b32f9bccc1bdf19adf62478f3492e1484155"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ohtf/clincalc/releases/download/v0.6.1/clincalc-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "38d26d48b76493aa4c02303af9d81a413cb15afa1028d2b1497f585bd28cb494"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ohtf/clincalc/releases/download/v0.6.1/clincalc-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "94b3c6a767fc4d00b34546a8f9bed2cf4f252e7183e3f6e7c530ccf1cf472e29"
    end
  end
  license all_of: ["AGPL-3.0-or-later", "LGPL-3.0-or-later"]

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
      bin.install "clincalc"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "clincalc"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "clincalc"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "clincalc"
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

class Clincalc < Formula
  desc "Open, auditable clinical calculators: a serde-only scoring engine plus the `clincalc` CLI and loopback REST API in one crate."
  homepage "https://ohtf.github.io/clincalc/"
  version "0.6.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ohtf/clincalc/releases/download/v0.6.0/clincalc-aarch64-apple-darwin.tar.xz"
      sha256 "9f2129e88843c3d2125c497b40632bbe126441478eea24a07fcc64fcc3452529"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ohtf/clincalc/releases/download/v0.6.0/clincalc-x86_64-apple-darwin.tar.xz"
      sha256 "1382208f3512ce87c2f1dbbdd4d8afcd31ce9521f906ca76eac01c86d5117c09"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ohtf/clincalc/releases/download/v0.6.0/clincalc-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "415327d3636ce9d00524d30d25b65ded15f3be6d93fac6e20d8c5ce843867684"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ohtf/clincalc/releases/download/v0.6.0/clincalc-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "7e2d4cd31f9b558315c4da80c1e2016f5a3ddbaf80bd58032c802d2851f40a6d"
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

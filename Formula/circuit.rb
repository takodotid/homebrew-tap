class Circuit < Formula
  desc "Declarative, vendor-neutral network configuration"
  homepage "https://circuit.tako.id"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/takodotid/circuit/releases/download/v1.6.2/circuit-darwin-arm64"
      sha256 "0ad7dbebee5621528a0b4e1351dddf026ae5a594294eda37e8a51ae83b198761"
    end
    on_intel do
      url "https://github.com/takodotid/circuit/releases/download/v1.6.2/circuit-darwin-x64"
      sha256 "6e4a38444e3c22fb1d6059e14d96b8954a27bb75e3340abca429856c593ee531"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/takodotid/circuit/releases/download/v1.6.2/circuit-linux-arm64"
      sha256 "20243c05deb2b61257bb3cdda05113871d05d7468781bc841ee65e76d45cab6e"
    end
    on_intel do
      url "https://github.com/takodotid/circuit/releases/download/v1.6.2/circuit-linux-x64"
      sha256 "5a47a87600efff4c70bc02d9353ae36ba50229afa769813fd34e4a0d1c10c76c"
    end
  end

  def install
    bin.install Dir["circuit-*"].first => "circuit"
    # With this file beside it, Circuit leaves its updates and its removal to Homebrew.
    (pkgshare/"package-manager").write <<~EOS
      brew upgrade takodotid/tap/circuit
      brew uninstall takodotid/tap/circuit
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/circuit --version").strip
  end
end

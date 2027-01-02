class Circuit < Formula
  desc "Declarative, vendor-neutral network configuration"
  homepage "https://circuit.tako.id"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/takodotid/circuit/releases/download/v1.13.1/circuit-darwin-arm64"
      sha256 "4e6286fd1430eb8812a4d981cf32e08ad950d44d43d64f1472af81cc91a41b4e"
    end
    on_intel do
      url "https://github.com/takodotid/circuit/releases/download/v1.13.1/circuit-darwin-x64"
      sha256 "24cc5436a767805fa556c7a27d29d0dda98a25c32c598b54d2d9139657a0e6e1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/takodotid/circuit/releases/download/v1.13.1/circuit-linux-arm64"
      sha256 "d36520e6fe098e6b32d1ce25cbcacaac901fbb9d184fd1405d6d48035e4530c4"
    end
    on_intel do
      url "https://github.com/takodotid/circuit/releases/download/v1.13.1/circuit-linux-x64"
      sha256 "ba68d01c842da19408015205245336133f7454c50ef716bb1ea3cd7024acc0ba"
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

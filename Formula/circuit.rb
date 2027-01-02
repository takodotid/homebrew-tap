class Circuit < Formula
  desc "Declarative, vendor-neutral network configuration"
  homepage "https://circuit.tako.id"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/takodotid/circuit/releases/download/v1.14.0/circuit-darwin-arm64"
      sha256 "049befb6cd29adddbb13e29fee4b0430a33d1517393145df32ff2acfdc5a7b01"
    end
    on_intel do
      url "https://github.com/takodotid/circuit/releases/download/v1.14.0/circuit-darwin-x64"
      sha256 "3b1a8b7e6b8d4e93fd35e6dd8a8964690a99e073ac1febd61ce96253ffb8e675"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/takodotid/circuit/releases/download/v1.14.0/circuit-linux-arm64"
      sha256 "475a4f5bf23649ae2d701718f582d809ce7c082fabb1aa5f3a6533f2fa2c69e9"
    end
    on_intel do
      url "https://github.com/takodotid/circuit/releases/download/v1.14.0/circuit-linux-x64"
      sha256 "6e1326320dde6a7dc6c42fd8d01afc3e6882ea28acef4e89194ed470a16c64b1"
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

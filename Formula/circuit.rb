class Circuit < Formula
  desc "Declarative, vendor-neutral network configuration"
  homepage "https://circuit.tako.id"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/takodotid/circuit/releases/download/v1.10.0/circuit-darwin-arm64"
      sha256 "c798d7cd8e44c2b87c7b11f4be7c06808cad5a0648909aaa312a218ca7666cf7"
    end
    on_intel do
      url "https://github.com/takodotid/circuit/releases/download/v1.10.0/circuit-darwin-x64"
      sha256 "c56576d521b0023ca353a0dd3f7510ea8874a54fc4f2151f37b4fb69b2364ef2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/takodotid/circuit/releases/download/v1.10.0/circuit-linux-arm64"
      sha256 "d6d675e5c56f4b77429ef19ba4de652d47cf04b8fd085e0a76ef0ddd552a9971"
    end
    on_intel do
      url "https://github.com/takodotid/circuit/releases/download/v1.10.0/circuit-linux-x64"
      sha256 "1c8b4d5f921669deb942e28ab65c58de1bc205322e4c7bcde9148ce65e8e1904"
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

class Circuit < Formula
  desc "Declarative, vendor-neutral network configuration"
  homepage "https://circuit.tako.id"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/takodotid/circuit/releases/download/v1.7.0/circuit-darwin-arm64"
      sha256 "1ee993068619a6aecda2c7c1cb2f26ecac809783c79ec9a1e4819821e284c664"
    end
    on_intel do
      url "https://github.com/takodotid/circuit/releases/download/v1.7.0/circuit-darwin-x64"
      sha256 "5d19d98d9c1a2b28a4cea7b31449e8ebb40f27c6c626f50a307496a51046cc7c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/takodotid/circuit/releases/download/v1.7.0/circuit-linux-arm64"
      sha256 "e1587b98c47e2e452212806e243e51425715744fa664c628c401a97189e63466"
    end
    on_intel do
      url "https://github.com/takodotid/circuit/releases/download/v1.7.0/circuit-linux-x64"
      sha256 "890a08dc71235c295a97a7c8b54d9753ebf7e55dd13601e55a20d6ce22a99a37"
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

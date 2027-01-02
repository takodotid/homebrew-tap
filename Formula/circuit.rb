class Circuit < Formula
  desc "Declarative, vendor-neutral network configuration"
  homepage "https://circuit.tako.id"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/takodotid/circuit/releases/download/v1.15.0/circuit-darwin-arm64"
      sha256 "2b076e7e0f7cabf5fd54077c1ef3794cd1b62f10942b55d191460dafd45b5af3"
    end
    on_intel do
      url "https://github.com/takodotid/circuit/releases/download/v1.15.0/circuit-darwin-x64"
      sha256 "71a0916a4ff8d155070681be9f95181fc4b779a02653e7f17fc599cf310db86f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/takodotid/circuit/releases/download/v1.15.0/circuit-linux-arm64"
      sha256 "705ce4f2b07b1e30ed6484e42cce252180019b0c421830698b0ab0227f5de9d9"
    end
    on_intel do
      url "https://github.com/takodotid/circuit/releases/download/v1.15.0/circuit-linux-x64"
      sha256 "b07eb61168cdb7b213fb307e1aaa77d5e1b119818f984c2f1dd15539a2f74e96"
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

class Circuit < Formula
  desc "Declarative, vendor-neutral network configuration"
  homepage "https://circuit.tako.id"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/takodotid/circuit/releases/download/v1.6.0/circuit-darwin-arm64"
      sha256 "3c2c5deed05fc957f8d3a02fdd59ed85bbeb78b380f626c43935aaeb5b619b13"
    end
    on_intel do
      url "https://github.com/takodotid/circuit/releases/download/v1.6.0/circuit-darwin-x64"
      sha256 "5c649db7c6517c001cc9b5ea2d9e0d24c9a069d26ba83064451f3f612b09edd7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/takodotid/circuit/releases/download/v1.6.0/circuit-linux-arm64"
      sha256 "df3e3d838fd7b102b58acb7dc429647c50f290ddd89e97d2f91af24fa25878d7"
    end
    on_intel do
      url "https://github.com/takodotid/circuit/releases/download/v1.6.0/circuit-linux-x64"
      sha256 "92403f8fc4cdaecbec46770f615386a2aabfb7959251eb29b8e085c5e09838ed"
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

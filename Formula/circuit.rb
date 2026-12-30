class Circuit < Formula
  desc "Declarative, vendor-neutral network configuration"
  homepage "https://circuit.tako.id"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/takodotid/circuit/releases/download/v1.6.3/circuit-darwin-arm64"
      sha256 "bc326cf0207435a21f712739df0c697c3dcaaecfc85ecbe0919cb191995f39a3"
    end
    on_intel do
      url "https://github.com/takodotid/circuit/releases/download/v1.6.3/circuit-darwin-x64"
      sha256 "2cc5afb356951c2a237ea7de201249cb64f893162f4b41878b6457191c2af107"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/takodotid/circuit/releases/download/v1.6.3/circuit-linux-arm64"
      sha256 "b4daff17282bdb2f30e2e8a647831c2a8e6cbed027cf294d39d30a2cfa4db51a"
    end
    on_intel do
      url "https://github.com/takodotid/circuit/releases/download/v1.6.3/circuit-linux-x64"
      sha256 "afca12d6fc0f732a53249e7fd73297d54d7085901f1cf825faf82173ef8c7ae3"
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

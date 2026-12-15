class Circuit < Formula
  desc "Declarative, vendor-neutral network configuration"
  homepage "https://circuit.tako.id"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/takodotid/circuit/releases/download/v1.5.0/circuit-darwin-arm64"
      sha256 "3612c16a49d301f8061759789075689eefe5f9f9d76e0bcbabc48f2171616fa0"
    end
    on_intel do
      url "https://github.com/takodotid/circuit/releases/download/v1.5.0/circuit-darwin-x64"
      sha256 "280c9879c98d947db0e98d94e3aca9fb9005a376569c9b52de6cc5c77e21cd01"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/takodotid/circuit/releases/download/v1.5.0/circuit-linux-arm64"
      sha256 "ca54fbc73f02a3c153bb2a16741eb937f313dc0b7e4380572dffd2aca9df3f19"
    end
    on_intel do
      url "https://github.com/takodotid/circuit/releases/download/v1.5.0/circuit-linux-x64"
      sha256 "ac91af3544cef6bd2637fec4490b5aef0bf587af9f484ad5c0e88fdff960c611"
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

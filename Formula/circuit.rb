class Circuit < Formula
  desc "Declarative, vendor-neutral network configuration"
  homepage "https://circuit.tako.id"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/takodotid/circuit/releases/download/v1.14.1/circuit-darwin-arm64"
      sha256 "bf54a805b55cc00859fa7ce1fc0af7609db44df650c34578b13ba1ec2fb08c1e"
    end
    on_intel do
      url "https://github.com/takodotid/circuit/releases/download/v1.14.1/circuit-darwin-x64"
      sha256 "eeaf1499ccff332fceb692d901806db63d0b4f3b556d79a121effc39a82a5e75"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/takodotid/circuit/releases/download/v1.14.1/circuit-linux-arm64"
      sha256 "c839073a73f4d5175a9dfce515a3044ac710404fdd845705b3ee8268f01197ba"
    end
    on_intel do
      url "https://github.com/takodotid/circuit/releases/download/v1.14.1/circuit-linux-x64"
      sha256 "7c35056ac3be2ba3ae930b69a622862590e29ff13c22d594956b43f18abc13f3"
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

class Circuit < Formula
  desc "Declarative, vendor-neutral network configuration"
  homepage "https://circuit.tako.id"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/takodotid/circuit/releases/download/v1.12.0/circuit-darwin-arm64"
      sha256 "d05416b24627a5f4607d795bfc2d89ebf127300c8bb963d40bbe76de3ae73f76"
    end
    on_intel do
      url "https://github.com/takodotid/circuit/releases/download/v1.12.0/circuit-darwin-x64"
      sha256 "9c8d172590f444a7a928ea6aebcfbc411d44118b6fcebdab7bbee8ac22850b83"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/takodotid/circuit/releases/download/v1.12.0/circuit-linux-arm64"
      sha256 "248bf2b29629c28e7838b47949bbbca9c8a2a0a2ed12bd5954999b3af9af6ab3"
    end
    on_intel do
      url "https://github.com/takodotid/circuit/releases/download/v1.12.0/circuit-linux-x64"
      sha256 "aec335b3c3c21c0d0f108e73ea4dd6b5746403557ac754fc3e26c690eb94054c"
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

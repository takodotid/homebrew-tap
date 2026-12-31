class Circuit < Formula
  desc "Declarative, vendor-neutral network configuration"
  homepage "https://circuit.tako.id"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/takodotid/circuit/releases/download/v1.8.0/circuit-darwin-arm64"
      sha256 "0f66ba2fe71d645cdb0cd92bbb0f38225d1d613074783ebff0dc41735f5cef9d"
    end
    on_intel do
      url "https://github.com/takodotid/circuit/releases/download/v1.8.0/circuit-darwin-x64"
      sha256 "c0bec57b4f42b996812c3ae6b6997df9f442dba378f230a0cf3eed14fbe247ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/takodotid/circuit/releases/download/v1.8.0/circuit-linux-arm64"
      sha256 "424022754d83f70282f1bf7c08a39d7a2b77c6d44061e773cba89ba8b3cfeca0"
    end
    on_intel do
      url "https://github.com/takodotid/circuit/releases/download/v1.8.0/circuit-linux-x64"
      sha256 "7926677036ff70c83251d4763c7f6643564a88564e489288da57c413f1eaeeb8"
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

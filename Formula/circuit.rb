class Circuit < Formula
  desc "Declarative, vendor-neutral network configuration"
  homepage "https://circuit.tako.id"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/takodotid/circuit/releases/download/v1.7.2/circuit-darwin-arm64"
      sha256 "552c8ff85ce1a0deafc3b25228aca49e37e5c492b8edb3a9046ff66551e1ca62"
    end
    on_intel do
      url "https://github.com/takodotid/circuit/releases/download/v1.7.2/circuit-darwin-x64"
      sha256 "b1378a5f47cb21bbeab6e4896b09687b6e9cd584300164983b99a0c902784aea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/takodotid/circuit/releases/download/v1.7.2/circuit-linux-arm64"
      sha256 "e1d14a7639353a64deb2fc05cb6cf51007aae3f25244fe5dc3acaff88ba536de"
    end
    on_intel do
      url "https://github.com/takodotid/circuit/releases/download/v1.7.2/circuit-linux-x64"
      sha256 "e533587bdd7739b1854c377bd4e7ad5bdec27c3745a92388a179b203ac392996"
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

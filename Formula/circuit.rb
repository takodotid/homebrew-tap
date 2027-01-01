class Circuit < Formula
  desc "Declarative, vendor-neutral network configuration"
  homepage "https://circuit.tako.id"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/takodotid/circuit/releases/download/v1.11.0/circuit-darwin-arm64"
      sha256 "1d42fe3979b4eefac1d15d14631e51e945115ca90ba37b6bc68920f1bb746e97"
    end
    on_intel do
      url "https://github.com/takodotid/circuit/releases/download/v1.11.0/circuit-darwin-x64"
      sha256 "3527b89352078762386996afe7cbaf2c6f4fa1bc4b9040de8047148c9a735039"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/takodotid/circuit/releases/download/v1.11.0/circuit-linux-arm64"
      sha256 "eef55bc3862b608784f801f13c54f76bc560cfaf3567f0a51cbc51c004d4ae2b"
    end
    on_intel do
      url "https://github.com/takodotid/circuit/releases/download/v1.11.0/circuit-linux-x64"
      sha256 "ad421d2bf6e1fcdd8195ba33ef4583b16bd662098528b61cb346b61427bc66cb"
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

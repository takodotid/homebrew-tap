class Circuit < Formula
  desc "Declarative, vendor-neutral network configuration"
  homepage "https://circuit.tako.id"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/takodotid/circuit/releases/download/v1.13.0/circuit-darwin-arm64"
      sha256 "8f0c89ad4d0dec89a2e0ed4ffd7e52394d92f0343545fb7ad60bf07dd9273a4e"
    end
    on_intel do
      url "https://github.com/takodotid/circuit/releases/download/v1.13.0/circuit-darwin-x64"
      sha256 "f75dffbc78b48ff69ab755d02645fb2e984360b436a51de065de6220a5cfff49"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/takodotid/circuit/releases/download/v1.13.0/circuit-linux-arm64"
      sha256 "19c1426b3a5cc3bf1cde10d822546193927ca5c70103e1b4b133554acc36bd63"
    end
    on_intel do
      url "https://github.com/takodotid/circuit/releases/download/v1.13.0/circuit-linux-x64"
      sha256 "736612f71887e7f71d7c9197fd8f229ee427f490d3442fba68660136acfb3658"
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

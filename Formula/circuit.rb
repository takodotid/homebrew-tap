class Circuit < Formula
  desc "Declarative, vendor-neutral network configuration"
  homepage "https://circuit.tako.id"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/takodotid/circuit/releases/download/v1.6.1/circuit-darwin-arm64"
      sha256 "7c8a29ce5e45570dfeb8c8d23bddc41ee45ba3277b1d8c55ebb2f63f9a123462"
    end
    on_intel do
      url "https://github.com/takodotid/circuit/releases/download/v1.6.1/circuit-darwin-x64"
      sha256 "61004dba02b17a8fd4685780db0980ecf8a3044101a9a5aaa0981820bdf4f35b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/takodotid/circuit/releases/download/v1.6.1/circuit-linux-arm64"
      sha256 "62f3dd9ae3ccbfc9e5f786334028c644024f5e47e9a30521cc2d4175cbe90171"
    end
    on_intel do
      url "https://github.com/takodotid/circuit/releases/download/v1.6.1/circuit-linux-x64"
      sha256 "6a931d5ac3ab7360427471bdfa39100afa9089415b89946dfa1084f3e1823a0b"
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

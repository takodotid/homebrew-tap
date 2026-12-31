class Circuit < Formula
  desc "Declarative, vendor-neutral network configuration"
  homepage "https://circuit.tako.id"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/takodotid/circuit/releases/download/v1.7.1/circuit-darwin-arm64"
      sha256 "a4d473ee467c4db8f80b9e9b95d2cb2e0133081c324ad021ea7e2148a31e3709"
    end
    on_intel do
      url "https://github.com/takodotid/circuit/releases/download/v1.7.1/circuit-darwin-x64"
      sha256 "258ada90e9afaed978350699733c648c14ce7e61c0d6566181653485192f2e6f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/takodotid/circuit/releases/download/v1.7.1/circuit-linux-arm64"
      sha256 "deea27e7fbd54872f345338375d716191fb78dbc268b6922812b7125d032b74e"
    end
    on_intel do
      url "https://github.com/takodotid/circuit/releases/download/v1.7.1/circuit-linux-x64"
      sha256 "20786afd24b01ca2a9f88c0f4d627f2ea9a8a263a4f05820975ede89765cb939"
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

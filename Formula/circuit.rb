class Circuit < Formula
  desc "Declarative, vendor-neutral network configuration"
  homepage "https://circuit.tako.id"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/takodotid/circuit/releases/download/v1.9.0/circuit-darwin-arm64"
      sha256 "dfb50a234dba4c04c5cc0885d67c544c5cbc7df7ffc0e103d3b44921beb015b5"
    end
    on_intel do
      url "https://github.com/takodotid/circuit/releases/download/v1.9.0/circuit-darwin-x64"
      sha256 "436c590d5e4605bcbf490c359de3cec4f4b1161f299f5ea5d5eb1b08a87daa9c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/takodotid/circuit/releases/download/v1.9.0/circuit-linux-arm64"
      sha256 "cdd1f8e93127f2517c5228392a310acf7503701bdc1205f048215a618724a74b"
    end
    on_intel do
      url "https://github.com/takodotid/circuit/releases/download/v1.9.0/circuit-linux-x64"
      sha256 "2a216ed1fda2f90f9a34f68ebfc79fbcd9b68da9cc12d85bbd919d82db7eac54"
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

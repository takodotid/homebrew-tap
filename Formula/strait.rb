class Strait < Formula
  desc "Virtual service between Kubernetes clusters at different sites"
  homepage "https://strait.tako.id"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/takodotid/strait/releases/download/v1.6.1/strait_v1.6.1_darwin_arm64.tar.gz"
      sha256 "38e08ce0633e657990f0677ec0456b5b3a5407acf5560d36eb26c6a4c6034d96"
    end
    on_intel do
      url "https://github.com/takodotid/strait/releases/download/v1.6.1/strait_v1.6.1_darwin_amd64.tar.gz"
      sha256 "ac7b0fc3ade151d02b32764c0ef3eecbe015b724c0562e612f2fe8992ca24c6d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/takodotid/strait/releases/download/v1.6.1/strait_v1.6.1_linux_arm64.tar.gz"
      sha256 "cda23adbe78f2778ea4f4626694517ca9707d3875a7e8a5a0caf064233186d7f"
    end
    on_intel do
      url "https://github.com/takodotid/strait/releases/download/v1.6.1/strait_v1.6.1_linux_amd64.tar.gz"
      sha256 "d34cc1307c85819e61e79db0d9aee347031831d5fdffdf2da40239cec6da4ffc"
    end
  end

  def install
    bin.install "strait"
    # kubectl-strait is the same binary, run by kubectl as "kubectl strait". kubectl completes it with
    # kubectl_complete-strait on the PATH.
    bin.install_symlink "strait" => "kubectl-strait"
    bin.install_symlink "strait" => "kubectl_complete-strait"
    man1.install Dir["man/man1/*.1"]
    generate_completions_from_executable(bin/"strait", "completion")
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/strait --version")
  end
end

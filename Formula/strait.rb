class Strait < Formula
  desc "Virtual service between Kubernetes clusters at different sites"
  homepage "https://strait.tako.id"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/takodotid/strait/releases/download/v1.6.2/strait_v1.6.2_darwin_arm64.tar.gz"
      sha256 "ef7edfad33e94781b73b9aeae56ec8c2e4e44a11e1ac6eac7ab241139e102a71"
    end
    on_intel do
      url "https://github.com/takodotid/strait/releases/download/v1.6.2/strait_v1.6.2_darwin_amd64.tar.gz"
      sha256 "79bee8fe0d4150605df01575d80960b0635ea8999fb804bb8db85e2ade5b697a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/takodotid/strait/releases/download/v1.6.2/strait_v1.6.2_linux_arm64.tar.gz"
      sha256 "a92123ed539b03a1eca6225211e9460494e15b840c63de23410ed9bf368ccbf4"
    end
    on_intel do
      url "https://github.com/takodotid/strait/releases/download/v1.6.2/strait_v1.6.2_linux_amd64.tar.gz"
      sha256 "2d187b4afe7550a6b0cffb5c0fc36225865f3fdd930ee721082b49f75403a7fb"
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

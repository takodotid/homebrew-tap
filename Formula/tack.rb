class Tack < Formula
  desc "Switch a stateful workload's primary between sites, in step with GitOps"
  homepage "https://tack.tako.id"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/takodotid/tack/releases/download/v1.7.1/tack-v1.7.1-darwin-arm64.tar.gz"
      sha256 "c44bf362446fc1b82adac2700f9ca6215f43c4f719b4f5513caaa7aac518c62a"
    end
    on_intel do
      url "https://github.com/takodotid/tack/releases/download/v1.7.1/tack-v1.7.1-darwin-amd64.tar.gz"
      sha256 "0df5ea5e52f5ba9f5b5e91443ff55045c89380e16d7784294a757ab601625b7d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/takodotid/tack/releases/download/v1.7.1/tack-v1.7.1-linux-arm64.tar.gz"
      sha256 "d23245bc736f4d6d53bff0e49943c8623c1c4005ce4713d75ebaab5a41c216a1"
    end
    on_intel do
      url "https://github.com/takodotid/tack/releases/download/v1.7.1/tack-v1.7.1-linux-amd64.tar.gz"
      sha256 "bce4bba849df33fceeffe6ebbe859d171b90506e9f304a5bccac4df040951104"
    end
  end

  def install
    bin.install "tack"
    man1.install Dir["man/man1/*.1"]
    pkgshare.install "failover.tako.id_sitefailovers.yaml"
    generate_completions_from_executable(bin/"tack", "completion")
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/tack --version")
  end
end

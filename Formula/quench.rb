class Quench < Formula
  desc "Warm-sandbox, diff-aware code verification CLI and MCP server for AI coding agents"
  homepage "https://github.com/akhanatoon/quench"
  version "0.6.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/akhanatoon/quench/releases/download/v0.6.4/quench_0.6.4_darwin_arm64.tar.gz"
      sha256 "7c281897f621a46560333972561118879197e6c74538815183fc0fe4ff7658bd"
    end

    on_intel do
      url "https://github.com/akhanatoon/quench/releases/download/v0.6.4/quench_0.6.4_darwin_amd64.tar.gz"
      sha256 "0b31e57703934e85623eba199d9204963faf6cce4550c3fbb20253518f0204a0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/akhanatoon/quench/releases/download/v0.6.4/quench_0.6.4_linux_arm64.tar.gz"
      sha256 "edcc2d67e15c7afd02c6211091707e09b6e875db19fd4708c7a9c027c2d5e33d"
    end

    on_intel do
      url "https://github.com/akhanatoon/quench/releases/download/v0.6.4/quench_0.6.4_linux_amd64.tar.gz"
      sha256 "590751a723f58906e8c26e4f1c66e96da09802871ee4bea4b711943f8515ccb0"
    end
  end

  def install
    bin.install "quench"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quench --version")
  end
end

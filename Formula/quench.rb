class Quench < Formula
  desc "Warm-sandbox, diff-aware code verification CLI and MCP server for AI coding agents"
  homepage "https://github.com/akhanatoon/quench"
  version "0.6.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/akhanatoon/quench/releases/download/v0.6.2/quench_0.6.2_darwin_arm64.tar.gz"
      sha256 "c3ac65843574fd094d3f63ab314fb7f588529eae723b06491f5d1486e71e2a17"
    end

    on_intel do
      url "https://github.com/akhanatoon/quench/releases/download/v0.6.2/quench_0.6.2_darwin_amd64.tar.gz"
      sha256 "f748347c35ba0831a4d34e5dd2800040c397672ba61c6b249095ee4027e508f6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/akhanatoon/quench/releases/download/v0.6.2/quench_0.6.2_linux_arm64.tar.gz"
      sha256 "97af5df3b8f0fabc230f5e4126f725eedd47417873da17526718671e1cb991a6"
    end

    on_intel do
      url "https://github.com/akhanatoon/quench/releases/download/v0.6.2/quench_0.6.2_linux_amd64.tar.gz"
      sha256 "16441a9a535b8ebe5f297db1bc9a5fd81e6e0803afd61b41ac23daa6b5a05cdf"
    end
  end

  def install
    bin.install "quench"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quench --version")
  end
end

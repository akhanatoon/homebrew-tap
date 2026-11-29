class Quench < Formula
  desc "Warm-sandbox, diff-aware code verification CLI and MCP server for AI coding agents"
  homepage "https://github.com/akhanatoon/quench"
  version "0.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/akhanatoon/quench/releases/download/v0.6.1/quench_0.6.1_darwin_arm64.tar.gz"
      sha256 "c30a4263d66b4fcb1e5baa263e943e28af5309e3c6cfa85ce2db96ae2d2991d3"
    end

    on_intel do
      url "https://github.com/akhanatoon/quench/releases/download/v0.6.1/quench_0.6.1_darwin_amd64.tar.gz"
      sha256 "9e9ea04f28b7e71bb094d57a5502feae154490575fc84f240a45034770ec4a01"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/akhanatoon/quench/releases/download/v0.6.1/quench_0.6.1_linux_arm64.tar.gz"
      sha256 "78efef0536df2c9975fdea8837b3e2c4d99d57a22ceb0fdaa69f5d0946be8809"
    end

    on_intel do
      url "https://github.com/akhanatoon/quench/releases/download/v0.6.1/quench_0.6.1_linux_amd64.tar.gz"
      sha256 "49fb10e2764afdfa6d67c5efc3a2812eb81c0b66d1d745d684493185eb4c3ab5"
    end
  end

  def install
    bin.install "quench"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quench --version")
  end
end

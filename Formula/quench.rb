class Quench < Formula
  desc "Warm-sandbox, diff-aware code verification CLI and MCP server for AI coding agents"
  homepage "https://github.com/akhanatoon/quench"
  version "0.6.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/akhanatoon/quench/releases/download/v0.6.5/quench_0.6.5_darwin_arm64.tar.gz"
      sha256 "0911028c577db59aef1029a125fe8e062da504e9e697d2ad9f4dab11a6731fa0"
    end

    on_intel do
      url "https://github.com/akhanatoon/quench/releases/download/v0.6.5/quench_0.6.5_darwin_amd64.tar.gz"
      sha256 "57b9fa1e7e5643eed20176323f2f65ab9cf9636b398362b5fce5bccbdf6fc98b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/akhanatoon/quench/releases/download/v0.6.5/quench_0.6.5_linux_arm64.tar.gz"
      sha256 "d064ec22e80b368d9f107e0a27ece1308420e3dce09bb651c77eade485a2114a"
    end

    on_intel do
      url "https://github.com/akhanatoon/quench/releases/download/v0.6.5/quench_0.6.5_linux_amd64.tar.gz"
      sha256 "59d39fa91dc96c9d3a52e18749631bb71dacff0c8c1c3c167250c6bd3a1a8216"
    end
  end

  def install
    bin.install "quench"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quench --version")
  end
end

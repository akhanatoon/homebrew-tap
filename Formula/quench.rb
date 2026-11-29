class Quench < Formula
  desc "Warm-sandbox, diff-aware code verification CLI and MCP server for AI coding agents"
  homepage "https://github.com/akhanatoon/quench"
  version "0.1.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/akhanatoon/quench/releases/download/v0.1.7/quench_0.1.7_darwin_arm64.tar.gz"
      sha256 "0dce22a38817be2515318c64335fa66e0e10970bc9c1e6010e6d889acf01994b"
    end

    on_intel do
      url "https://github.com/akhanatoon/quench/releases/download/v0.1.7/quench_0.1.7_darwin_amd64.tar.gz"
      sha256 "3d4a11a6e46ae48252dba50fa3d68f404d8346a2bfeb3efd22d484f700d32726"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/akhanatoon/quench/releases/download/v0.1.7/quench_0.1.7_linux_arm64.tar.gz"
      sha256 "334aeb34db9e59ff357bda4006f41c977fefbc6e17f08f6add88a205a2724fe9"
    end

    on_intel do
      url "https://github.com/akhanatoon/quench/releases/download/v0.1.7/quench_0.1.7_linux_amd64.tar.gz"
      sha256 "3ac74d0085a02044e79a48df6dca7bc6572a8920e364b8edaa0b53f664f0d238"
    end
  end

  def install
    bin.install "quench"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quench --version")
  end
end

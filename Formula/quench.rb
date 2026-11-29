class Quench < Formula
  desc "Warm-sandbox, diff-aware code verification CLI and MCP server for AI coding agents"
  homepage "https://github.com/akhanatoon/quench"
  version "0.1.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/akhanatoon/quench/releases/download/v0.1.4/quench_0.1.4_darwin_arm64.tar.gz"
      sha256 "0e197cac5d6162bd92070b0d4ecc2623baf364fc598fb38f575feaa4fe30bd1e"
    end

    on_intel do
      url "https://github.com/akhanatoon/quench/releases/download/v0.1.4/quench_0.1.4_darwin_amd64.tar.gz"
      sha256 "9d6c347e5b89b117d3ba436438d9a503d4b18bf1476882f2dd0d84dea748a187"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/akhanatoon/quench/releases/download/v0.1.4/quench_0.1.4_linux_arm64.tar.gz"
      sha256 "3850cbb0bca1c64735c01bd52eb3d99d42b1a1bfa4481f07954e10f25be0d496"
    end

    on_intel do
      url "https://github.com/akhanatoon/quench/releases/download/v0.1.4/quench_0.1.4_linux_amd64.tar.gz"
      sha256 "580efe20ee0b4f3fc39e0a44226de85b03588bbbf344e6696ae19c33b7489815"
    end
  end

  def install
    bin.install "quench"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quench --version")
  end
end

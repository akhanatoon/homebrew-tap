class Quench < Formula
  desc "Warm-sandbox, diff-aware code verification CLI and MCP server for AI coding agents"
  homepage "https://github.com/akhanatoon/quench"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/akhanatoon/quench/releases/download/v0.6.0/quench_0.6.0_darwin_arm64.tar.gz"
      sha256 "902eb5870a21b1c7013df4a1f6b9e157bec07f32c293507dcaed20745b87d203"
    end

    on_intel do
      url "https://github.com/akhanatoon/quench/releases/download/v0.6.0/quench_0.6.0_darwin_amd64.tar.gz"
      sha256 "290c86d1d020e34dd4b600d3d4d0003316b63d19a35b5170395ab541315c1a07"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/akhanatoon/quench/releases/download/v0.6.0/quench_0.6.0_linux_arm64.tar.gz"
      sha256 "40b2b2de0931ba570b58c7b70608c8821bc8bfb14ce0a3ad7d742ed6f7c2352f"
    end

    on_intel do
      url "https://github.com/akhanatoon/quench/releases/download/v0.6.0/quench_0.6.0_linux_amd64.tar.gz"
      sha256 "af3caff5574f3219ce656cd08fa6634bdb9d165d024572b052a190229170f1ff"
    end
  end

  def install
    bin.install "quench"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quench --version")
  end
end

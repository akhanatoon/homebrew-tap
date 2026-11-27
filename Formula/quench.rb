class Quench < Formula
  desc "Warm-sandbox, diff-aware code verification CLI and MCP server for AI coding agents"
  homepage "https://github.com/akhanatoon/quench"
  version "0.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/akhanatoon/quench/releases/download/v0.1.3/quench_0.1.3_darwin_arm64.tar.gz"
      sha256 "666f40d293b5b5bf3ef74e71c48d26ba54f11b8f7ce961d45d8a526c5cd8ba01"
    end

    on_intel do
      url "https://github.com/akhanatoon/quench/releases/download/v0.1.3/quench_0.1.3_darwin_amd64.tar.gz"
      sha256 "0b9487afe4f1b8ad67ad78fb9be49da4f941f57fff66823b538ffd0e517ea562"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/akhanatoon/quench/releases/download/v0.1.3/quench_0.1.3_linux_arm64.tar.gz"
      sha256 "6ca616efab60d6b75c5d3bb6f59a3ee275c2645e9712111fd8b4b072b665c241"
    end

    on_intel do
      url "https://github.com/akhanatoon/quench/releases/download/v0.1.3/quench_0.1.3_linux_amd64.tar.gz"
      sha256 "eba99833febc5d201bb0bd7e1297ff68621532bf8f2115c59f963f33a87cd7ce"
    end
  end

  def install
    bin.install "quench"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quench --version")
  end
end

class Quench < Formula
  desc "Warm-sandbox, diff-aware code verification CLI and MCP server for AI coding agents"
  homepage "https://github.com/akhanatoon/quench"
  version "0.1.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/akhanatoon/quench/releases/download/v0.1.5/quench_0.1.5_darwin_arm64.tar.gz"
      sha256 "8e7492ebea0924fba721db0697eea4086deadd0f4104e16beb095c431b1ccd01"
    end

    on_intel do
      url "https://github.com/akhanatoon/quench/releases/download/v0.1.5/quench_0.1.5_darwin_amd64.tar.gz"
      sha256 "794519b22d57fc53460d779c4fd9996872efea54a77283ff682287ae6f46f192"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/akhanatoon/quench/releases/download/v0.1.5/quench_0.1.5_linux_arm64.tar.gz"
      sha256 "e7d193d08094c2683208dafbef5a914a18e39ad705ad5f4946c5b06ed7298ac6"
    end

    on_intel do
      url "https://github.com/akhanatoon/quench/releases/download/v0.1.5/quench_0.1.5_linux_amd64.tar.gz"
      sha256 "e2d1656dcf438f45e6b3a79a572ceedfb6aed4c504203fb549260db85a993d13"
    end
  end

  def install
    bin.install "quench"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quench --version")
  end
end

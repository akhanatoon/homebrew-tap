class Quench < Formula
  desc "Warm-sandbox, diff-aware code verification CLI and MCP server for AI coding agents"
  homepage "https://github.com/akhanatoon/quench"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/akhanatoon/quench/releases/download/v0.1.2/quench_0.1.2_darwin_arm64.tar.gz"
      sha256 "a75f1aa49cdd7ee8dcc5e011a2cc6e9d5dd153b8f62bf5e580dc415252c5243d"
    end

    on_intel do
      url "https://github.com/akhanatoon/quench/releases/download/v0.1.2/quench_0.1.2_darwin_amd64.tar.gz"
      sha256 "19c6e75709666e8385aeef36d8d43fd25a5a8194e0a54704d98c0c828ab5b523"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/akhanatoon/quench/releases/download/v0.1.2/quench_0.1.2_linux_arm64.tar.gz"
      sha256 "4c8a029fe7a64924240d9c1483c300e9447b44c2f4df1c2e4560e8c2a3752020"
    end

    on_intel do
      url "https://github.com/akhanatoon/quench/releases/download/v0.1.2/quench_0.1.2_linux_amd64.tar.gz"
      sha256 "33e34bc6bc24e34eb62eea87c5115d7f1d15ceefa647b720a14cd5f8ee6eaf77"
    end
  end

  def install
    bin.install "quench"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quench --version")
  end
end

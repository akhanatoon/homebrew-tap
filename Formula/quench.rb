class Quench < Formula
  desc "Warm-sandbox, diff-aware code verification CLI and MCP server for AI coding agents"
  homepage "https://github.com/akhanatoon/quench"
  version "0.6.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/akhanatoon/quench/releases/download/v0.6.6/quench_0.6.6_darwin_arm64.tar.gz"
      sha256 "1cfc9f8713d40466bde52fc9cdaf93b8893c8e3a2f6c1e189edf452ebd87e7ee"
    end

    on_intel do
      url "https://github.com/akhanatoon/quench/releases/download/v0.6.6/quench_0.6.6_darwin_amd64.tar.gz"
      sha256 "c83571f188e0da6b0db33ca3b4df6bee4a627ec29d51844f9392f1e9a3ea06ad"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/akhanatoon/quench/releases/download/v0.6.6/quench_0.6.6_linux_arm64.tar.gz"
      sha256 "006045c59c0b65c38e0e15c5d55fbbfc1d110a980893afeabde119f964119136"
    end

    on_intel do
      url "https://github.com/akhanatoon/quench/releases/download/v0.6.6/quench_0.6.6_linux_amd64.tar.gz"
      sha256 "5850c96c58d9b22d31c8341aa3dc63ff68e87e751af30d0e4710162a6d76d41e"
    end
  end

  def install
    bin.install "quench"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quench --version")
  end
end

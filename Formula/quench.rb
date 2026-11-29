class Quench < Formula
  desc "Warm-sandbox, diff-aware code verification CLI and MCP server for AI coding agents"
  homepage "https://github.com/akhanatoon/quench"
  version "0.6.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/akhanatoon/quench/releases/download/v0.6.3/quench_0.6.3_darwin_arm64.tar.gz"
      sha256 "5c280a6ecda8c54124e655499cab93164e01010ae757cc6d47e5912db03a42d6"
    end

    on_intel do
      url "https://github.com/akhanatoon/quench/releases/download/v0.6.3/quench_0.6.3_darwin_amd64.tar.gz"
      sha256 "69ea23bc503e34056aaa8a5280a56238cc8801cf1320c9cb2dde6462eccbf9a4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/akhanatoon/quench/releases/download/v0.6.3/quench_0.6.3_linux_arm64.tar.gz"
      sha256 "3301379f3ac5cf08bb9c67daa36b207ffc53a4465f799b9e8ad3b161d7f827a0"
    end

    on_intel do
      url "https://github.com/akhanatoon/quench/releases/download/v0.6.3/quench_0.6.3_linux_amd64.tar.gz"
      sha256 "90c8219e9c162d0408f57c98e12cd68d74323e8bdc6ec04a238f9e74c0f86acf"
    end
  end

  def install
    bin.install "quench"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quench --version")
  end
end

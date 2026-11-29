class Quench < Formula
  desc "Warm-sandbox, diff-aware code verification CLI and MCP server for AI coding agents"
  homepage "https://github.com/akhanatoon/quench"
  version "0.1.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/akhanatoon/quench/releases/download/v0.1.6/quench_0.1.6_darwin_arm64.tar.gz"
      sha256 "c80cc28724259a8bcacdf8b8543d50f870e35adbb773b331fead821f4ca53204"
    end

    on_intel do
      url "https://github.com/akhanatoon/quench/releases/download/v0.1.6/quench_0.1.6_darwin_amd64.tar.gz"
      sha256 "0045ecf4deafb287583af00d05ab7dd279c27e9bb64d75c95e6d625ed2e27229"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/akhanatoon/quench/releases/download/v0.1.6/quench_0.1.6_linux_arm64.tar.gz"
      sha256 "807e94471e65d234e5e9958d5d8aae8e1a4b62cb742e83e9dc1bc4dadc991877"
    end

    on_intel do
      url "https://github.com/akhanatoon/quench/releases/download/v0.1.6/quench_0.1.6_linux_amd64.tar.gz"
      sha256 "0fbd9bafa22ef42eed499a3a05fd540651c93a02ca74e4668913c1ee0ddcf182"
    end
  end

  def install
    bin.install "quench"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quench --version")
  end
end

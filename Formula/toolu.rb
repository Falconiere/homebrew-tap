class Toolu < Formula
  desc "Code-quality rules for coding agents, as one native binary"
  homepage "https://github.com/Falconiere/toolu"
  version "10.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Falconiere/toolu/releases/download/v10.6.0/toolu-darwin-arm64.tar.gz"
      sha256 "d30cb8cf6abe98e0d57c9db524160853d4c6527a68cd41a72ff864d70dea9111"
    end
    on_intel do
      url "https://github.com/Falconiere/toolu/releases/download/v10.6.0/toolu-darwin-amd64.tar.gz"
      sha256 "85e28d89966e989c1bb381a20a01829a0bc0add8d6a113e0ebfebe9f4fda616d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Falconiere/toolu/releases/download/v10.6.0/toolu-linux-arm64.tar.gz"
      sha256 "f7cf842c703ebf64711c8f771e6d445814c2c4acc1722ee084dd78146bb32dda"
    end
    on_intel do
      url "https://github.com/Falconiere/toolu/releases/download/v10.6.0/toolu-linux-amd64.tar.gz"
      sha256 "124beb7be739b5327d94d3c5ccaedae8ddc9cbdcc21cd7a76fe118b0bc08cd3d"
    end
  end

  def install
    bin.install "toolu"
    generate_completions_from_executable(bin/"toolu", "completions")
  end

  test do
    assert_match "toolu #{version}", shell_output("#{bin}/toolu --version")
  end
end

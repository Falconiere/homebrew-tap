class Toolu < Formula
  desc "Code-quality rules for coding agents, as one native binary"
  homepage "https://github.com/Falconiere/toolu"
  version "10.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Falconiere/toolu/releases/download/v10.6.1/toolu-darwin-arm64.tar.gz"
      sha256 "b3c8128767dfefc6993d038005918501d0af91df9df27bc8d68f1d4ecfd0f029"
    end
    on_intel do
      url "https://github.com/Falconiere/toolu/releases/download/v10.6.1/toolu-darwin-amd64.tar.gz"
      sha256 "8b20fe51ccd6403c5ad6abd4eedd3fafa01a8f5d931ea95c413bfeae13916c4f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Falconiere/toolu/releases/download/v10.6.1/toolu-linux-arm64.tar.gz"
      sha256 "ca43a8e7f52380c7d0c8dcaf0470c18f53155f35756e3fa594f42d79eb8e63c3"
    end
    on_intel do
      url "https://github.com/Falconiere/toolu/releases/download/v10.6.1/toolu-linux-amd64.tar.gz"
      sha256 "95d85218c46606087504490b87e5f30a9074943349b95f069b6c6609c08720ad"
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

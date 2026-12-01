class Toolu < Formula
  desc "Code-quality rules for coding agents, as one native binary"
  homepage "https://github.com/Falconiere/toolu"
  version "10.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Falconiere/toolu/releases/download/v10.7.0/toolu-darwin-arm64.tar.gz"
      sha256 "98d9900200c9f62d8b00cc398a2d653663843b42fe1d8ce0e2274fb083f253a8"
    end
    on_intel do
      url "https://github.com/Falconiere/toolu/releases/download/v10.7.0/toolu-darwin-amd64.tar.gz"
      sha256 "df651f2d08fb1dc5b2d563d96454a8dc32f8cca6e8fc24e429e9534053645017"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Falconiere/toolu/releases/download/v10.7.0/toolu-linux-arm64.tar.gz"
      sha256 "b1309a55d100b8c70ca0125506d03084379c8ba8025a4798ede77a20add25a9f"
    end
    on_intel do
      url "https://github.com/Falconiere/toolu/releases/download/v10.7.0/toolu-linux-amd64.tar.gz"
      sha256 "9ef7d97ae436eecb985f1e35c572b57f78e6f1fbe7b3e9766a7d8c3fe14b6052"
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

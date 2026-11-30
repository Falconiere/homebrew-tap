class Toolu < Formula
  desc "Code-quality rules for coding agents, as one native binary"
  homepage "https://github.com/Falconiere/toolu"
  version "10.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Falconiere/toolu/releases/download/v10.5.0/toolu-darwin-arm64.tar.gz"
      sha256 "b8916307a401f72e2e0a40dffcbc758f30ed5745243d24d24784aaf586597d50"
    end
    on_intel do
      url "https://github.com/Falconiere/toolu/releases/download/v10.5.0/toolu-darwin-amd64.tar.gz"
      sha256 "8c45da2ff9b5ef456016589ebf93eb3322659c7d9d90d8a5250fb4d60232e79c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Falconiere/toolu/releases/download/v10.5.0/toolu-linux-arm64.tar.gz"
      sha256 "003d5f99951e040395bdf586a214e4b74ab5e18a3c1fc65e681a7dd775614e08"
    end
    on_intel do
      url "https://github.com/Falconiere/toolu/releases/download/v10.5.0/toolu-linux-amd64.tar.gz"
      sha256 "31ea9b413338c73b30eaddcb6a1c2512b89a559471d01d087426ce47f2b8b122"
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

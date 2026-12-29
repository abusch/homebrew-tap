class Sinuous < Formula
  desc "Simple TUI for controlling local Sonos speakers"
  homepage "https://github.com/abusch/sinuous"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abusch/sinuous/releases/download/v0.6.1/sinuous-aarch64-apple-darwin.tar.gz"
      sha256 "72b495c66a7b9faacb69beb53340ab0d3a01bb2221c1a91683380a2041553c5b"
    end
    on_intel do
      url "https://github.com/abusch/sinuous/releases/download/v0.6.1/sinuous-x86_64-apple-darwin.tar.gz"
      sha256 "00d2af347ddbe960f6628cb5b5f5c4f151c56430a817039c477a8ebaecb9d138"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abusch/sinuous/releases/download/v0.6.1/sinuous-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b7e949c22e12d7da875d074f3ff28e8fa312e47025d85f94906dda11c6d25372"
    end
    on_intel do
      url "https://github.com/abusch/sinuous/releases/download/v0.6.1/sinuous-x86_64-unknown-linux-musl.tar.gz"
      sha256 "92488f390b9c22e57b2d22df012b2168d155af670affdfed9212123f66dd7593"
    end
  end

  def install
    bin.install "sinuous"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sinuous --version")
  end
end

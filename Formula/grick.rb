# The formula of grick v0.1.0, written by scripts/formula.sh of grick's
# repository for each release: a change by hand goes at the next one.
class Grick < Formula
  desc "CLI of Grick, a GPU marketplace for batch jobs"
  homepage "https://grick.dev"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/grick-dev/homebrew-tap/releases/download/v0.1.0/grick-darwin-arm64"
      sha256 "d94c70fb28cb05b76233d67ad7039f40029323dbd6a4ccad6e9817f0ec475425"
    end
    on_intel do
      url "https://github.com/grick-dev/homebrew-tap/releases/download/v0.1.0/grick-darwin-amd64"
      sha256 "92370d7643056c15efef3e491825389e99ccafbd9910cd3a1a14c0aada07f73a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/grick-dev/homebrew-tap/releases/download/v0.1.0/grick-linux-arm64"
      sha256 "c5f35fdbfb0360f0bbc31cddffdde1624081593d0cd553093e9d03716b0eedcb"
    end
    on_intel do
      url "https://github.com/grick-dev/homebrew-tap/releases/download/v0.1.0/grick-linux-amd64"
      sha256 "bf4bcf6fbc9c6e68e1f4f74e967ca185595103d0040d0b2a8b1989190246f3c9"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "grick-#{os}-#{arch}" => "grick"
  end

  test do
    assert_match "grick v#{version} ", shell_output("#{bin}/grick version")
  end
end

# The formula of grick v0.1.6, written by scripts/formula.sh of grick's
# repository for each release: a change by hand goes at the next one.
class Grick < Formula
  desc "CLI of Grick, a GPU marketplace for batch jobs"
  homepage "https://grick.dev"
  version "0.1.6"

  on_macos do
    on_arm do
      url "https://github.com/grick-dev/homebrew-tap/releases/download/v0.1.6/grick-darwin-arm64"
      sha256 "0e73f05d46b5a11ffccc7fea32f746d2c74ec41b803565ef7137446b0dda398e"
    end
    on_intel do
      url "https://github.com/grick-dev/homebrew-tap/releases/download/v0.1.6/grick-darwin-amd64"
      sha256 "34b909239b61e8c49c9001c84834a2366dd06e514825bd1b544b91cfab702017"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/grick-dev/homebrew-tap/releases/download/v0.1.6/grick-linux-arm64"
      sha256 "6b9ed2022cb0db2da0c54fc6fddfd98a9680f28839bf11f49ac0bdbef8263f1b"
    end
    on_intel do
      url "https://github.com/grick-dev/homebrew-tap/releases/download/v0.1.6/grick-linux-amd64"
      sha256 "8e80249ddac1a77845b49f72e79d163dc99b461a04fb7841e661a17d2a63c6e9"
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

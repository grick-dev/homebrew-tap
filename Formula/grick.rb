# The formula of grick v0.1.2, written by scripts/formula.sh of grick's
# repository for each release: a change by hand goes at the next one.
class Grick < Formula
  desc "CLI of Grick, a GPU marketplace for batch jobs"
  homepage "https://grick.dev"
  version "0.1.2"

  on_macos do
    on_arm do
      url "https://github.com/grick-dev/homebrew-tap/releases/download/v0.1.2/grick-darwin-arm64"
      sha256 "d5f238979b96647f9ccf8fda9ce8a84d7d4146bbecfda319966620203a11c1e3"
    end
    on_intel do
      url "https://github.com/grick-dev/homebrew-tap/releases/download/v0.1.2/grick-darwin-amd64"
      sha256 "a69b0362e284df94e0fd45bc472aa6862943436345102f43064933dafd4b49c5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/grick-dev/homebrew-tap/releases/download/v0.1.2/grick-linux-arm64"
      sha256 "d658deef1b3b170bfd09755923b624c5118bdc908d9d27ae045adab37b54c609"
    end
    on_intel do
      url "https://github.com/grick-dev/homebrew-tap/releases/download/v0.1.2/grick-linux-amd64"
      sha256 "5d36237d114a32bad4b3f0cfa3186b8fcc15ec2a31f53c6c962af33dd02f708a"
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

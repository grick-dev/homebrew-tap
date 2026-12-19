# The formula of grick v0.1.3, written by scripts/formula.sh of grick's
# repository for each release: a change by hand goes at the next one.
class Grick < Formula
  desc "CLI of Grick, a GPU marketplace for batch jobs"
  homepage "https://grick.dev"
  version "0.1.3"

  on_macos do
    on_arm do
      url "https://github.com/grick-dev/homebrew-tap/releases/download/v0.1.3/grick-darwin-arm64"
      sha256 "1484db3b6844f4daefe9904c43e8a6737040ed8739b41f6b08b4fecce5bd5465"
    end
    on_intel do
      url "https://github.com/grick-dev/homebrew-tap/releases/download/v0.1.3/grick-darwin-amd64"
      sha256 "632f06f51f9699f82c977cf8a593f3568a345df7f677395a4157f6641826b160"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/grick-dev/homebrew-tap/releases/download/v0.1.3/grick-linux-arm64"
      sha256 "c77685ead2d658efb6b397fecc3e095a5ed82ac0c1674d24079f7dc9d06df12f"
    end
    on_intel do
      url "https://github.com/grick-dev/homebrew-tap/releases/download/v0.1.3/grick-linux-amd64"
      sha256 "ac25d179ba8f9968e8f95b5c7297f4f1f8e931ab1780ed3df52612d186d1a399"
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

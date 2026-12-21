# The formula of grick v0.1.4, written by scripts/formula.sh of grick's
# repository for each release: a change by hand goes at the next one.
class Grick < Formula
  desc "CLI of Grick, a GPU marketplace for batch jobs"
  homepage "https://grick.dev"
  version "0.1.4"

  on_macos do
    on_arm do
      url "https://github.com/grick-dev/homebrew-tap/releases/download/v0.1.4/grick-darwin-arm64"
      sha256 "870d2d852fd544ed3de240a04ba0b3170ca6a807b5b44a7e14c13819d028d6d5"
    end
    on_intel do
      url "https://github.com/grick-dev/homebrew-tap/releases/download/v0.1.4/grick-darwin-amd64"
      sha256 "e9c59f937bce1c6cb9f41cc66a19bb19fa9103fbe98bbc79e343d9f622c84538"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/grick-dev/homebrew-tap/releases/download/v0.1.4/grick-linux-arm64"
      sha256 "b570f2fd4d07aac237e1065629d14771ad97f51383dd7eb9f47301c0933c0db0"
    end
    on_intel do
      url "https://github.com/grick-dev/homebrew-tap/releases/download/v0.1.4/grick-linux-amd64"
      sha256 "ba3399f8ca050a2575aefe4d7f6fb12bbbeb5cfde359197a66dfc7d2749a1e71"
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

# The formula of grick v0.1.5, written by scripts/formula.sh of grick's
# repository for each release: a change by hand goes at the next one.
class Grick < Formula
  desc "CLI of Grick, a GPU marketplace for batch jobs"
  homepage "https://grick.dev"
  version "0.1.5"

  on_macos do
    on_arm do
      url "https://github.com/grick-dev/homebrew-tap/releases/download/v0.1.5/grick-darwin-arm64"
      sha256 "5c12922d2037b7a2fc0dff1f3e83780399a16dd1d422f7534660199ff025bd57"
    end
    on_intel do
      url "https://github.com/grick-dev/homebrew-tap/releases/download/v0.1.5/grick-darwin-amd64"
      sha256 "f89686eb073455aedf869506a9df4f3b18509d84e4b9585db0470336f9495576"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/grick-dev/homebrew-tap/releases/download/v0.1.5/grick-linux-arm64"
      sha256 "6f641591a0a6d2ce44ebe5ac94f23e2daf739d4d537a406f602a50a7f7785998"
    end
    on_intel do
      url "https://github.com/grick-dev/homebrew-tap/releases/download/v0.1.5/grick-linux-amd64"
      sha256 "acc33192b911765299d550a3e9b7cf2510a8dda91b9421843bb5fd1691631ec4"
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

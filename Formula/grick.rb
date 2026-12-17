# The formula of grick v0.1.1, written by scripts/formula.sh of grick's
# repository for each release: a change by hand goes at the next one.
class Grick < Formula
  desc "CLI of Grick, a GPU marketplace for batch jobs"
  homepage "https://grick.dev"
  version "0.1.1"

  on_macos do
    on_arm do
      url "https://github.com/grick-dev/homebrew-tap/releases/download/v0.1.1/grick-darwin-arm64"
      sha256 "43a215dbd18002c3e715b8e6d6ce17ada2bb825924d083801f3c6b403321d741"
    end
    on_intel do
      url "https://github.com/grick-dev/homebrew-tap/releases/download/v0.1.1/grick-darwin-amd64"
      sha256 "70c68af209a228c902b38e93bc745aff9523847b38c6c736425693398e6377cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/grick-dev/homebrew-tap/releases/download/v0.1.1/grick-linux-arm64"
      sha256 "508b8cfa87d5be03937d09ba7f16a47d147cc6eebe46746fcc67bf84a2438721"
    end
    on_intel do
      url "https://github.com/grick-dev/homebrew-tap/releases/download/v0.1.1/grick-linux-amd64"
      sha256 "32b79bed3fc1da330bff8fc4936eac5e1fb57fb836dd91c67a3bbdc78cba1e99"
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

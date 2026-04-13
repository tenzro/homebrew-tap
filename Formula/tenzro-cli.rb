class TenzroCli < Formula
  desc "CLI for Tenzro Network — the operating system for the AI economy"
  homepage "https://tenzro.com"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tenzro/tenzro-cli/releases/download/v#{version}/tenzro-cli-aarch64-apple-darwin.tar.gz"
      sha256 "fbefd974fec2e95ca6cb951e9943e0766950359633426d2a878f6b86cdabccb5"
    else
      url "https://github.com/tenzro/tenzro-cli/releases/download/v#{version}/tenzro-cli-x86_64-apple-darwin.tar.gz"
      sha256 "PLACEHOLDER_SHA256_X64_MACOS"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/tenzro/tenzro-cli/releases/download/v#{version}/tenzro-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "PLACEHOLDER_SHA256_ARM64_LINUX"
    else
      url "https://github.com/tenzro/tenzro-cli/releases/download/v#{version}/tenzro-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "PLACEHOLDER_SHA256_X64_LINUX"
    end
  end

  def install
    bin.install "tenzro"
  end

  test do
    assert_match "tenzro", shell_output("#{bin}/tenzro version")
  end
end

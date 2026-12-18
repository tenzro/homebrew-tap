class TenzroCoder < Formula
  desc "Terminal coding agent with verified model routing"
  homepage "https://coder.tenzro.xyz"
  version "0.174.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tenzrolabs/tenzro-coder-releases/releases/download/v#{version}/tenzro-coder-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "fa5d2ce0afc933a84477373a721859ca10e71343f73de202023d55a611d1e745"
    else
      url "https://github.com/tenzrolabs/tenzro-coder-releases/releases/download/v#{version}/tenzro-coder-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "0d81343a21541605ffe9bcbe9876f80d3f33ee29bf940f27f669c91bde3d8464"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/tenzrolabs/tenzro-coder-releases/releases/download/v#{version}/tenzro-coder-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "43e118bd1a7861a2a5988afdb5c8b8921bbe0d4022f4208307a300aa8f8f210e"
    else
      url "https://github.com/tenzrolabs/tenzro-coder-releases/releases/download/v#{version}/tenzro-coder-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7a7add677a0d2632de00b2beba7def523e4911b13a45a4ac12a9e179b1e742a5"
    end
  end

  def install
    libexec.install "tenzro-coder", "route-verify.mjs"
    bin.install_symlink libexec/"tenzro-coder"
  end

  def caveats
    "Install Node.js 20 or newer to verify signed model receipts offline."
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tenzro-coder --version")
    assert_path_exists libexec/"route-verify.mjs"
  end
end

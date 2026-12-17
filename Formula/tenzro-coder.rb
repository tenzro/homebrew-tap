class TenzroCoder < Formula
  desc "Coding agent in your terminal, on the models of the Tenzro Network"
  homepage "https://coder.tenzro.xyz"
  version "0.174.0"
  license "Apache-2.0"

  base = "https://github.com/tenzrolabs/tenzro-coder-releases/releases/download/v#{version}/tenzro-coder-#{version}"

  on_macos do
    on_arm do
      url "#{base}-aarch64-apple-darwin.tar.gz"
      sha256 "fc5c50161d7ffd647d17224b7c29bea03b677f17927e113fa94a02a77f287132"
    end
    on_intel do
      url "#{base}-x86_64-apple-darwin.tar.gz"
      sha256 "b9ba5cd32796b8d923523de3d65a040bd1fb78ca7b464181ea9bfad2fdb7f8d2"
    end
  end

  on_linux do
    on_arm do
      url "#{base}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a867bb8cd0e58d1b0142b61363e0926d9f3586f5c576dbd34f46bf24d683b8de"
    end
    on_intel do
      url "#{base}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4d1588661fc164792968d6bb2215a4719b30474b7dbd5798136b84e78c49767c"
    end
  end

  def install
    bin.install "tenzro-coder"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tenzro-coder --version")
  end
end

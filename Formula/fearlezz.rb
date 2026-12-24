class Fearlezz < Formula
  desc "Proof for work done by AI agents"
  homepage "https://github.com/fearlezz-dev/fearlezz"
  version "0.13.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.13.0/fearlezz-aarch64-apple-darwin.tar.gz"
      sha256 "ca282d8cb5b1661b3fa8f6751d580d8f5d4174c07a8f39e5009e5718a0aa9cb2"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.13.0/fearlezz-x86_64-apple-darwin.tar.gz"
      sha256 "0cd3f38951a0430d3476ff37aed643192fedb9016a8a5dc48afeea529976b6ef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.13.0/fearlezz-aarch64-unknown-linux-musl.tar.gz"
      sha256 "77d8e82ce65a0e8ad516cc00e7524a36f25f17420e401a7cb9d28c1116bc0084"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.13.0/fearlezz-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a99d071f48b05acebadc57c1314e8c641002328dec88c3cc42f60e6d1d0d51c9"
    end
  end

  def install
    bin.install "fearlezz"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fearlezz --version")
  end
end

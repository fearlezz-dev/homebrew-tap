class Fearlezz < Formula
  desc "Proof for work done by AI agents"
  homepage "https://github.com/fearlezz-dev/fearlezz"
  version "0.14.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.14.0/fearlezz-aarch64-apple-darwin.tar.gz"
      sha256 "fc6867d7a8fd0344bd4ae0f01eb0e6c2518b212f8a189c7c0cfa835d29b4cbbc"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.14.0/fearlezz-x86_64-apple-darwin.tar.gz"
      sha256 "7339b352eb267633189b1eef0cb40da29fe827020a103f5e264320937415fb3a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.14.0/fearlezz-aarch64-unknown-linux-musl.tar.gz"
      sha256 "334e0f38eb1eeaffb044c396d7d524b8e41f6566316c63d0db09024d5094cf08"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.14.0/fearlezz-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4e37c09a0f274b84117dcb1f0a999cce054ac6d9546baf79bc96a543b29e9afb"
    end
  end

  def install
    bin.install "fearlezz"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fearlezz --version")
  end
end

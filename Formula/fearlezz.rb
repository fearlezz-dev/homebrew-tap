class Fearlezz < Formula
  desc "Proof for work done by AI agents"
  homepage "https://github.com/fearlezz-dev/fearlezz"
  version "0.18.6"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.6/fearlezz-aarch64-apple-darwin.tar.gz"
      sha256 "ff0c02527941dafebf045d58f4efc0c5c0a77c3f9fa7d92f3a926c7f744a884e"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.6/fearlezz-x86_64-apple-darwin.tar.gz"
      sha256 "4ebfcbcd943a2c3eb1c73577dfd57f2691bf5fc943a1830886e18466762d6299"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.6/fearlezz-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6fa1f6fd5cabcdc589841a0d3b74ebeda6098268db112c507c5ed789e9b075b9"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.6/fearlezz-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7032849b83522af00a941e37e0f8129bf9ff145ed7ef2781d1504a6f4b323edb"
    end
  end

  def install
    bin.install "fearlezz"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fearlezz --version")
  end
end

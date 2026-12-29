class Fearlezz < Formula
  desc "Proof for work done by AI agents"
  homepage "https://github.com/fearlezz-dev/fearlezz"
  version "0.18.4"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.4/fearlezz-aarch64-apple-darwin.tar.gz"
      sha256 "619dfcd2b97ce3a0f6fed69cde24c05832958832eac1d91209f40ddea27085d9"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.4/fearlezz-x86_64-apple-darwin.tar.gz"
      sha256 "07d37e4c525de71eacb37fb1ff516c53e9350697899031fb98aed80db224e243"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.4/fearlezz-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7549e4a2c980d3bc2fccfc7e5226796f59c8f235d9363e11b11f26382e1890d9"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.4/fearlezz-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0ac4ff46c35e33bbc60e0b61f7df0214eac18b6dd795aaf779927b4bf29985e5"
    end
  end

  def install
    bin.install "fearlezz"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fearlezz --version")
  end
end

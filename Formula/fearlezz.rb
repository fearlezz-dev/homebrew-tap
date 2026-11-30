class Fearlezz < Formula
  desc "Proof for work done by AI agents"
  homepage "https://github.com/fearlezz-dev/fearlezz"
  version "0.6.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.6.0/fearlezz-aarch64-apple-darwin.tar.gz"
      sha256 "78b11cbd4be8fa171c68dbecf758158e600669c60d8412c3ddf5148f1f683276"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.6.0/fearlezz-x86_64-apple-darwin.tar.gz"
      sha256 "be23b32963f80271b44b3ec84b534bd2f77e2c57eb213e79020676295dbb7545"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.6.0/fearlezz-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a45084dcadd2b7c76444b04d0b63ac9d20e3b939995c38e6f6bb8c16d1c9dc39"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.6.0/fearlezz-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f06f4946dfa35b0d7af05bfd727ace2e8da6a88d7a897438308f70588682c17c"
    end
  end

  def install
    bin.install "fearlezz"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fearlezz --version")
  end
end

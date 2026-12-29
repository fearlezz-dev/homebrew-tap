class Fearlezz < Formula
  desc "Proof for work done by AI agents"
  homepage "https://github.com/fearlezz-dev/fearlezz"
  version "0.18.7"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.7/fearlezz-aarch64-apple-darwin.tar.gz"
      sha256 "b175994ffa55d6d44fb164b6c947a608d3f5647531f0a38400a6d0be59db84ed"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.7/fearlezz-x86_64-apple-darwin.tar.gz"
      sha256 "74beecb8efc082054a93d94d70597b4ffefe762c4497a286e08f5321be105580"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.7/fearlezz-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5943067886d7a2da2ce064bc71217bec5068e50732ff44a7cd19f8562a5ffd92"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.7/fearlezz-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5e44406c55aac99dece17d6646530e71ec5daab2bbdd8b527906a1e8aa46a91d"
    end
  end

  def install
    bin.install "fearlezz"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fearlezz --version")
  end
end

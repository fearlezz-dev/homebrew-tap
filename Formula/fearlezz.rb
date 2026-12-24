class Fearlezz < Formula
  desc "Proof for work done by AI agents"
  homepage "https://github.com/fearlezz-dev/fearlezz"
  version "0.12.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.12.1/fearlezz-aarch64-apple-darwin.tar.gz"
      sha256 "b93d251c0e17328db713f34737356e23afb4bfd061bda8958357f8f1fa00e130"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.12.1/fearlezz-x86_64-apple-darwin.tar.gz"
      sha256 "370b4b87aa70cac813acf39cadfd81140ee10b04f7d9524924f5650ef0646440"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.12.1/fearlezz-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3fe4080e8deb5bce1cd5a5414ace8eb30066a1f5feace342b2ac5358e9b10ee0"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.12.1/fearlezz-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6282b944ec0693dcfbb9fc11e0f6553428b1edcd908e4f9918001846c71335af"
    end
  end

  def install
    bin.install "fearlezz"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fearlezz --version")
  end
end

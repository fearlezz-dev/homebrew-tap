class Fearlezz < Formula
  desc "Proof for work done by AI agents"
  homepage "https://github.com/fearlezz-dev/fearlezz"
  version "0.17.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.17.0/fearlezz-aarch64-apple-darwin.tar.gz"
      sha256 "b73ef738360e752afa0348b9f6816fb4d6701a9993747b2ce34e6f2f456463d0"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.17.0/fearlezz-x86_64-apple-darwin.tar.gz"
      sha256 "d7677f99784075f62dcaf81a0d13cf2e7130c13e8bc3c5745d9a7c354d4720a7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.17.0/fearlezz-aarch64-unknown-linux-musl.tar.gz"
      sha256 "37abd05e7c31ab71178a244b6f8fdc99bd491b01705bcfca0e6a640ddbd0a8c1"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.17.0/fearlezz-x86_64-unknown-linux-musl.tar.gz"
      sha256 "271a994c86ffb58ee2f243435fb729ed2cb314c9c5ba1f92803bd3870d7fb845"
    end
  end

  def install
    bin.install "fearlezz"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fearlezz --version")
  end
end

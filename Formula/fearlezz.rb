class Fearlezz < Formula
  desc "Proof for work done by AI agents"
  homepage "https://github.com/fearlezz-dev/fearlezz"
  version "0.18.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.1/fearlezz-aarch64-apple-darwin.tar.gz"
      sha256 "8b898523d20b58bf71139b05eac7eb77cf02bee8cd0b2d1e674d869c7c558727"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.1/fearlezz-x86_64-apple-darwin.tar.gz"
      sha256 "96ffba4aad9757a403021beccee761f54b1d8a94eba40bf574ba3550d3a2e007"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.1/fearlezz-aarch64-unknown-linux-musl.tar.gz"
      sha256 "86d6aa510b2c4b4b660a6239e31aa8c8848023245c16ae6a686cc91a1f1e5dc7"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.1/fearlezz-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b045b333efe42880e8b90273811653c384803701bfe739da0ce4cdbc8c7c7515"
    end
  end

  def install
    bin.install "fearlezz"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fearlezz --version")
  end
end

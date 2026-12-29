class Fearlezz < Formula
  desc "Proof for work done by AI agents"
  homepage "https://github.com/fearlezz-dev/fearlezz"
  version "0.18.11"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.11/fearlezz-aarch64-apple-darwin.tar.gz"
      sha256 "172805247484b91970c149218360c025cde56a8ad77acac7b5c4fefe5d4289bd"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.11/fearlezz-x86_64-apple-darwin.tar.gz"
      sha256 "b9a5d8886edc05d40a033f932b1cc93d0f92a85dd9c61cc538c8d84ebcf81c66"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.11/fearlezz-aarch64-unknown-linux-musl.tar.gz"
      sha256 "736b6b88aaf135fdfb705bf232668becc195fd4ecc7bf685176af9037d338b64"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.11/fearlezz-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b6276623b44749d89858c70efe1744f7e6328f5474afd1c2913e29370a089119"
    end
  end

  def install
    bin.install "fearlezz"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fearlezz --version")
  end
end

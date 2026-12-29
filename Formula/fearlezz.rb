class Fearlezz < Formula
  desc "Proof for work done by AI agents"
  homepage "https://github.com/fearlezz-dev/fearlezz"
  version "0.18.5"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.5/fearlezz-aarch64-apple-darwin.tar.gz"
      sha256 "82792daf3267a7903701fd0fc4b3f7601166327f5999a2c9ed185efc81bbf990"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.5/fearlezz-x86_64-apple-darwin.tar.gz"
      sha256 "53422726bb0efeaaf66c10681741e1a66d467a52030c174f5a322f4e253883aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.5/fearlezz-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fcfa51a22b195af1f4a73aee8f77ad9006c0dbcd08204be9fe2e99d476aff53f"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.5/fearlezz-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e0cc6205c5fa2577a4368e9de3d01867e14711535e675bd419b1a062daf57677"
    end
  end

  def install
    bin.install "fearlezz"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fearlezz --version")
  end
end

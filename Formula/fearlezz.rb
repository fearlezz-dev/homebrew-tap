class Fearlezz < Formula
  desc "Proof for work done by AI agents"
  homepage "https://github.com/fearlezz-dev/fearlezz"
  version "0.6.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.6.1/fearlezz-aarch64-apple-darwin.tar.gz"
      sha256 "c61894e0f23a6b632f7ac8583f0c786236515c7ab0d589849cf382914c506b7e"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.6.1/fearlezz-x86_64-apple-darwin.tar.gz"
      sha256 "ddf1fdea674535a4af2315706457d277069341dd8309f9bbe2ffd69a9a5f176d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.6.1/fearlezz-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ed8c6699cf8c1e61ad886775ce752aedbf5d496d005b025452883d9e0e599eb6"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.6.1/fearlezz-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f970e37f57de8f2710190cd00f8384387ebd1f4bf6bdc1de3e907d834879ec45"
    end
  end

  def install
    bin.install "fearlezz"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fearlezz --version")
  end
end

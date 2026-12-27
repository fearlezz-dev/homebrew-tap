class Fearlezz < Formula
  desc "Proof for work done by AI agents"
  homepage "https://github.com/fearlezz-dev/fearlezz"
  version "0.16.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.16.0/fearlezz-aarch64-apple-darwin.tar.gz"
      sha256 "8dbb222ed236579fc9cfe6a37cb75489edbb5c22b0baf2db163e78b36d93e8ca"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.16.0/fearlezz-x86_64-apple-darwin.tar.gz"
      sha256 "986332326aee0a955eb9324deb5e8824e7c572471df7b76bd3744c534d5d4eac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.16.0/fearlezz-aarch64-unknown-linux-musl.tar.gz"
      sha256 "19710da8c90345ad0f208ce1329a92e5371c302cd132b91ba8f92fe3cfe92830"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.16.0/fearlezz-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c04792467886c18c3f2a4580e84411055495d61e3349300a5314569128bcaa5f"
    end
  end

  def install
    bin.install "fearlezz"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fearlezz --version")
  end
end

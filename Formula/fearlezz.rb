class Fearlezz < Formula
  desc "Proof for work done by AI agents"
  homepage "https://github.com/fearlezz-dev/fearlezz"
  version "0.18.12"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.12/fearlezz-aarch64-apple-darwin.tar.gz"
      sha256 "ba8044605f768384f380a161527ff8731784efb02ebd32fb5e5bd365112053d8"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.12/fearlezz-x86_64-apple-darwin.tar.gz"
      sha256 "37a78db7d8336cd11061dd4e1a326231b308eb96233d3a03b3351598e2a05475"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.12/fearlezz-aarch64-unknown-linux-musl.tar.gz"
      sha256 "351efe9169e598311c0c9c7b97fc1e588bd48a7983df30cd1d8657cd6b8d6355"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.12/fearlezz-x86_64-unknown-linux-musl.tar.gz"
      sha256 "94ba4df388bb6fd4cf14db42ce2c5d20012bab942b481ee4f01bb91ef2b532e0"
    end
  end

  def install
    bin.install "fearlezz"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fearlezz --version")
  end
end

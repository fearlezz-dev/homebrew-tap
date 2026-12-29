class Fearlezz < Formula
  desc "Proof for work done by AI agents"
  homepage "https://github.com/fearlezz-dev/fearlezz"
  version "0.18.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.3/fearlezz-aarch64-apple-darwin.tar.gz"
      sha256 "e16c3f6d4cbb3f24ec43c9fca66eaa7ddf7bdc682edcdd25c8d20626248f6fa9"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.3/fearlezz-x86_64-apple-darwin.tar.gz"
      sha256 "5742530e01bf0f7f48a129682ade6a3830cfd36c7298854714be88ef87369662"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.3/fearlezz-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3f40fa58e10ad488a37a257837a2a5a3a32cdcf99fb406c875e29d0a49e3479b"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.3/fearlezz-x86_64-unknown-linux-musl.tar.gz"
      sha256 "609168401dba25db80e601de50164131a5b4cf759b8cc8984b3bbf8fb953979b"
    end
  end

  def install
    bin.install "fearlezz"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fearlezz --version")
  end
end

class Fearlezz < Formula
  desc "Proof for work done by AI agents"
  homepage "https://github.com/fearlezz-dev/fearlezz"
  version "0.18.10"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.10/fearlezz-aarch64-apple-darwin.tar.gz"
      sha256 "dcafb079c25c679b55b2c239848fb5f69548dc1cf364410ce72b01604473fd05"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.10/fearlezz-x86_64-apple-darwin.tar.gz"
      sha256 "40e076e977dd9984bc69f88c1f772d3771328fa119fc5ba580ee66e9b78c1e5c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.10/fearlezz-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d740481fd818521daca2afe838fdeab737940bb091d9ec067631348f5c248c29"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.10/fearlezz-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9ec76e1f935eed748ffdaed21ba47ad16eac0e96effb5fd9c8aa760d190888e5"
    end
  end

  def install
    bin.install "fearlezz"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fearlezz --version")
  end
end

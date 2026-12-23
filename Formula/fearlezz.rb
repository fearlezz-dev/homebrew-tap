class Fearlezz < Formula
  desc "Proof for work done by AI agents"
  homepage "https://github.com/fearlezz-dev/fearlezz"
  version "0.12.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.12.0/fearlezz-aarch64-apple-darwin.tar.gz"
      sha256 "8ce55a5bba4612c93f6bd5413063fc9549f6ab6a465601e557bd67542a45d09c"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.12.0/fearlezz-x86_64-apple-darwin.tar.gz"
      sha256 "1afd26c74bf6a17682372402bc21fe57e4085dc94f518da01fc7b448701057a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.12.0/fearlezz-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ff1eafe1e633db6ceb07c7879fb6148b7e4118c3340e3151a6d46b3f09693fda"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.12.0/fearlezz-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0421a004ddbb373a101dbd496eb84967f55f9ce3dce38a64170fde3b14b7ff98"
    end
  end

  def install
    bin.install "fearlezz"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fearlezz --version")
  end
end

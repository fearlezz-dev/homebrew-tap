class Fearlezz < Formula
  desc "Proof for work done by AI agents"
  homepage "https://github.com/fearlezz-dev/fearlezz"
  version "0.18.9"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.9/fearlezz-aarch64-apple-darwin.tar.gz"
      sha256 "e442c79687acd2ca0b514ac9f555cc56902c507eed9701e694f78d341f80b8ef"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.9/fearlezz-x86_64-apple-darwin.tar.gz"
      sha256 "9abc363d6e7be8d790502e87774bba2fea7eb6c2e928c823831bbdb67407be04"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.9/fearlezz-aarch64-unknown-linux-musl.tar.gz"
      sha256 "565a16c4b34611b1a2e9a6291ea297c4fe103f6d618f03f3993754c9c5edfdbf"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.9/fearlezz-x86_64-unknown-linux-musl.tar.gz"
      sha256 "43a52142b5771bbdff9d3c970f3bb16423ee058e5d6ffbfd19ee0cab9d725a6c"
    end
  end

  def install
    bin.install "fearlezz"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fearlezz --version")
  end
end

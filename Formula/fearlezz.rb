class Fearlezz < Formula
  desc "Proof for work done by AI agents"
  homepage "https://github.com/fearlezz-dev/fearlezz"
  version "0.10.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.10.0/fearlezz-aarch64-apple-darwin.tar.gz"
      sha256 "42fc32d58d9da6de1901bc39722e26528358d09ded7e8ecd22c92f6d1f6cdd02"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.10.0/fearlezz-x86_64-apple-darwin.tar.gz"
      sha256 "391c743879569e9f47cc82c42abc1c09f64e51c04b491cad34083d486322529a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.10.0/fearlezz-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bff6a3e026644abceafd8cc83d972e95334de2bd818bc87a7c6650df6be724d1"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.10.0/fearlezz-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a41a6886718e969e03d606eccdf162b88c3b34af3cb0e464f00004021e95e158"
    end
  end

  def install
    bin.install "fearlezz"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fearlezz --version")
  end
end

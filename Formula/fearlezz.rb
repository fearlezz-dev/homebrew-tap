class Fearlezz < Formula
  desc "Proof for work done by AI agents"
  homepage "https://github.com/fearlezz-dev/fearlezz"
  version "0.9.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.9.0/fearlezz-aarch64-apple-darwin.tar.gz"
      sha256 "ecf047e7f71c4d4ae469f4d9722180685f4f2ffe3942be80b6d279e5cf508e37"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.9.0/fearlezz-x86_64-apple-darwin.tar.gz"
      sha256 "46269c12495bb695896286cb50e7e4d1ee968d86331184b4f369d28c6cfb0dce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.9.0/fearlezz-aarch64-unknown-linux-musl.tar.gz"
      sha256 "44bdeeef0d51d1974d305c95c431d8e91aff9c4648d71d3f104dd029ca2a6966"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.9.0/fearlezz-x86_64-unknown-linux-musl.tar.gz"
      sha256 "de4c7277d44044d8f387dbec4db33a371e2b15d1ba39fc5ace8c92ac36853a5f"
    end
  end

  def install
    bin.install "fearlezz"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fearlezz --version")
  end
end

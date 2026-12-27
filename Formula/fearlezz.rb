class Fearlezz < Formula
  desc "Proof for work done by AI agents"
  homepage "https://github.com/fearlezz-dev/fearlezz"
  version "0.15.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.15.0/fearlezz-aarch64-apple-darwin.tar.gz"
      sha256 "ab73bb677854f933d6e62f6d3e7362d67665ac00d8dcc550111717f3995b8c33"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.15.0/fearlezz-x86_64-apple-darwin.tar.gz"
      sha256 "005ab39c5f03055fefcf71e62e62d19f3d9adbda6704429a7c8686f8d5419fce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.15.0/fearlezz-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3adbff9478798006ada2b15bf14eebbceea330debd89027138f2165f35263d92"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.15.0/fearlezz-x86_64-unknown-linux-musl.tar.gz"
      sha256 "19ac2cc39d7d13277a0cf279caf02578f5db693c4bdde91cf4572539704243ca"
    end
  end

  def install
    bin.install "fearlezz"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fearlezz --version")
  end
end

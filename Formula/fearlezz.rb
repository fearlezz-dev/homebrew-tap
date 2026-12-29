class Fearlezz < Formula
  desc "Proof for work done by AI agents"
  homepage "https://github.com/fearlezz-dev/fearlezz"
  version "0.18.8"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.8/fearlezz-aarch64-apple-darwin.tar.gz"
      sha256 "d47e84a10ecd07c22f7175c3347a6caf0ad2a07f12239311caf7c001386f0605"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.8/fearlezz-x86_64-apple-darwin.tar.gz"
      sha256 "7ff3d7c90233b092a99fcaadb55cca8cd690f87b481659474076023ae5e9d7aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.8/fearlezz-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e470260afda25211140446c4110924450e560ae2d811b77fd0cfd824de2ddfa4"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.8/fearlezz-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6fa78743d24cfcab81e3c63def9fba362fd4bcd2367036d2bc365dc67a62d05b"
    end
  end

  def install
    bin.install "fearlezz"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fearlezz --version")
  end
end

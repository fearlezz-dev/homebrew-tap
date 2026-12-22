class Fearlezz < Formula
  desc "Proof for work done by AI agents"
  homepage "https://github.com/fearlezz-dev/fearlezz"
  version "0.8.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.8.0/fearlezz-aarch64-apple-darwin.tar.gz"
      sha256 "ae7b0de4ee20492d167afcd78aa33f50cbeffa2f4e7ea600e97795166fe2ab90"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.8.0/fearlezz-x86_64-apple-darwin.tar.gz"
      sha256 "ed6258c1d6e67c576cbadc4cbff16aa8c052877d0df13a58a7a982cbc1b86ca2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.8.0/fearlezz-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2742a7c3011a55afb8aae3fdc8674af07bb5ce4733f41c091626d9b00b65ba24"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.8.0/fearlezz-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bbc70ddf8340e45e0f4a77310aa0ac1ee65967fa144a084289a72ef768a5645d"
    end
  end

  def install
    bin.install "fearlezz"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fearlezz --version")
  end
end

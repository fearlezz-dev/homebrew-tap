class Fearlezz < Formula
  desc "Proof for work done by AI agents"
  homepage "https://github.com/fearlezz-dev/fearlezz"
  version "0.7.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.7.0/fearlezz-aarch64-apple-darwin.tar.gz"
      sha256 "f3a66020ca7a7c0357b7af11eefa2d7400dd6665140a1e6ac5206758a33b33a4"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.7.0/fearlezz-x86_64-apple-darwin.tar.gz"
      sha256 "5b891499aeaab799da0d6de4549a2604a78cd0d672d1ab4eb8547736280b76ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.7.0/fearlezz-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7a4edbfb4cc6e5f0978d283fd9b137e395bd779e8a513c75c786d3ffe6786b7b"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.7.0/fearlezz-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3e7bfb52cdec6766ad0eb6d63c603495d709926495468cee410df63e176a30ff"
    end
  end

  def install
    bin.install "fearlezz"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fearlezz --version")
  end
end

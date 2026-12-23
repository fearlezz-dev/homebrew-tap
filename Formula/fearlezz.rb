class Fearlezz < Formula
  desc "Proof for work done by AI agents"
  homepage "https://github.com/fearlezz-dev/fearlezz"
  version "0.10.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.10.1/fearlezz-aarch64-apple-darwin.tar.gz"
      sha256 "fc9376ec7b1991abb79a5c3fdd7eff07f3bc908e97db5cf31d770bbe9ef4aee1"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.10.1/fearlezz-x86_64-apple-darwin.tar.gz"
      sha256 "e0c294c6b5d53c4d7b71c5a584b3f579a85511d147cae6532b3b5c7717aaffb9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.10.1/fearlezz-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7274948f54b0e03e3442e0fb1f4db3684431a932039fd48a4aaffa8331b086c6"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.10.1/fearlezz-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6bf39af0c73206f13206b34666811f2b4b04fce02fe44d0a459ff954cfa00b40"
    end
  end

  def install
    bin.install "fearlezz"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fearlezz --version")
  end
end

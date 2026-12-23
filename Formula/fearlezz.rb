class Fearlezz < Formula
  desc "Proof for work done by AI agents"
  homepage "https://github.com/fearlezz-dev/fearlezz"
  version "0.11.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.11.0/fearlezz-aarch64-apple-darwin.tar.gz"
      sha256 "676ab308c540c48d7869f68f0fc3eff6c3fca1117c9f6b61c58a3b65d1008f90"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.11.0/fearlezz-x86_64-apple-darwin.tar.gz"
      sha256 "b4950d6e5d74780e4ad066a54edb50f51b1346836c5969d0f6e840bc5697a4b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.11.0/fearlezz-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5c1563f9b46d7de15786919403f40caa7ea4f86c14894129616ea0f818454a9c"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.11.0/fearlezz-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9a75991d5681a3a4e712b9b72845029004f1d220f891629ad295e559e6b76521"
    end
  end

  def install
    bin.install "fearlezz"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fearlezz --version")
  end
end

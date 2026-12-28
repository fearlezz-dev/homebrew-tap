class Fearlezz < Formula
  desc "Proof for work done by AI agents"
  homepage "https://github.com/fearlezz-dev/fearlezz"
  version "0.18.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.0/fearlezz-aarch64-apple-darwin.tar.gz"
      sha256 "fada5fc9f7a93176ed980273459c0ddcb998780710f7278ff7ce11914f399e90"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.0/fearlezz-x86_64-apple-darwin.tar.gz"
      sha256 "60995ac95fd63ba59775043ccf8ca6ce4b167b2bda7e7c01802a402b6a949fc9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.0/fearlezz-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4ed8083eedf8c00d2be8ed4a8c098c38dfa4e5613f51042fab164a0ec73526bc"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.0/fearlezz-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a32e2313638c66bd98fad4a042221eaf54e61293e8098be6ead01265ae78f38b"
    end
  end

  def install
    bin.install "fearlezz"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fearlezz --version")
  end
end

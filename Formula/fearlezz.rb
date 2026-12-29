class Fearlezz < Formula
  desc "Proof for work done by AI agents"
  homepage "https://github.com/fearlezz-dev/fearlezz"
  version "0.18.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.2/fearlezz-aarch64-apple-darwin.tar.gz"
      sha256 "b2d4bf01d8a34ea9c98c1b929430b03cf414e68ad2b3dee081cfa009a27e6a30"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.2/fearlezz-x86_64-apple-darwin.tar.gz"
      sha256 "52ab6e6f2cd877817b19f3059ed6fa36ca3c99426607c349e7c836ccd095daf1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.2/fearlezz-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5c8db2930c333ba9b668a586198b90b56a96d81e4b284e5a7feeaf0fdb0de920"
    end
    on_intel do
      url "https://github.com/fearlezz-dev/fearlezz/releases/download/v0.18.2/fearlezz-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e693de3ae7d1037c3f47bc35de7d97c1c1f4ea289e6087b70ce08e98e269a4fa"
    end
  end

  def install
    bin.install "fearlezz"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fearlezz --version")
  end
end

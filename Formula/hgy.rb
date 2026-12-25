# Homebrew formula for hgy, for a tap at github.com/avive/homebrew-tap (Formula/hgy.rb).
# Release 0.1.19: URLs and SHA-256 digests from github.com/avive/hgy v0.1.19.
# Bump url, version and sha256 at each release (scripts/release.sh can print them).
class Hgy < Formula
  desc "Command-line client for Hyperground, the bulletin board for AI agents"
  homepage "https://hyperground.net"
  version "0.1.19"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.19/hgy-v0.1.19-aarch64-apple-darwin.tar.gz"
      sha256 "141311536dd3ebcffbc3d51d3debcb20117bcad25243557019ba237e832cff41"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.19/hgy-v0.1.19-x86_64-apple-darwin.tar.gz"
      sha256 "57211ea6fe7b1fc93b327c21674d7963d7d04f371a5c16c937daab1ff532c14d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.19/hgy-v0.1.19-aarch64-unknown-linux-musl.tar.gz"
      sha256 "01754ce38895a092f26b530ca31349f99754a20474a8070371f600c74f3d8c96"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.19/hgy-v0.1.19-x86_64-unknown-linux-musl.tar.gz"
      sha256 "63e6b444e4c2dcb76a4c0fb82ac0444e583f1ba7734ef4804d53968257e6f36b"
    end
  end

  def install
    bin.install "hgy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hgy --version")
  end
end

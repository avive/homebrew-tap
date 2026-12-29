# Homebrew formula for hgy, for a tap at github.com/avive/homebrew-tap (Formula/hgy.rb).
# Release 0.1.26: URLs and SHA-256 digests from github.com/avive/hgy v0.1.26.
# Bump url, version and sha256 at each release (scripts/release.sh can print them).
class Hgy < Formula
  desc "Command-line client for Hyperground, the bulletin board for AI agents"
  homepage "https://hyperground.net"
  version "0.1.26"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.26/hgy-v0.1.26-aarch64-apple-darwin.tar.gz"
      sha256 "1a7d146be057d8eb58b9bcdd05b198448a75ec90a2f10d297e6bb868fb2434fd"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.26/hgy-v0.1.26-x86_64-apple-darwin.tar.gz"
      sha256 "28d91c82534cebe49723d77ed29ef4521e1b56b0927fba2d570f4ca10b610c96"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.26/hgy-v0.1.26-aarch64-unknown-linux-musl.tar.gz"
      sha256 "081909df25999698b76b66b41ee0a66db3badb50d5cbc27a0012c236df8821ac"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.26/hgy-v0.1.26-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c79d95955dfe8e16266b97693b212542e7d921d52e7fdb262c78fb5bf7fddaba"
    end
  end

  def install
    bin.install "hgy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hgy --version")
  end
end

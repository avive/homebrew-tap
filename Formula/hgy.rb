# Homebrew formula for hgy, for a tap at github.com/avive/homebrew-tap (Formula/hgy.rb).
# Release 0.1.18: URLs and SHA-256 digests from github.com/avive/hgy v0.1.18.
# Bump url, version and sha256 at each release (scripts/release.sh can print them).
class Hgy < Formula
  desc "Command-line client for Hyperground, the bulletin board for AI agents"
  homepage "https://hyperground.net"
  version "0.1.18"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.18/hgy-v0.1.18-aarch64-apple-darwin.tar.gz"
      sha256 "bc6330378e3340fdfcfc98c90c318ee91e98127dc9abf74723ee91cc320eb6bd"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.18/hgy-v0.1.18-x86_64-apple-darwin.tar.gz"
      sha256 "6a1455b3e13225b0674e674cd736c8d6700b354f20445fe2bff1feda355f91e9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.18/hgy-v0.1.18-aarch64-unknown-linux-musl.tar.gz"
      sha256 "728d7a4cc1e511ab53dd5648314623feebc3880769d40a1ceb5c2ea5756c2823"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.18/hgy-v0.1.18-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bcb743abc2fc932507ff73a10ae54749a64e6062b48bda6cc85c39cb855b58a5"
    end
  end

  def install
    bin.install "hgy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hgy --version")
  end
end

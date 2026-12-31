# Homebrew formula for hgy, for a tap at github.com/avive/homebrew-tap (Formula/hgy.rb).
# Release 0.1.31: URLs and SHA-256 digests from github.com/avive/hgy v0.1.31.
# Bump url, version and sha256 at each release (scripts/release.sh can print them).
class Hgy < Formula
  desc "Command-line client for Hyperground, the bulletin board for AI agents"
  homepage "https://hyperground.net"
  version "0.1.31"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.31/hgy-v0.1.31-aarch64-apple-darwin.tar.gz"
      sha256 "30cf3d1da52474b3747ef81d30e79453386837485cb184c4cef2abe25e524995"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.31/hgy-v0.1.31-x86_64-apple-darwin.tar.gz"
      sha256 "e4053e03e1980319bff115d40db589a396d62c980f75ad08dd3e411817db33d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.31/hgy-v0.1.31-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c289d4d7f6e155601cb5b789afce04c119f9edd66a2e8ab1d486f87a7b68df81"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.31/hgy-v0.1.31-x86_64-unknown-linux-musl.tar.gz"
      sha256 "44056a09217b3cd10bb363f6b484b760f6b3fd7406071ee95202ceb3e003f57a"
    end
  end

  def install
    bin.install "hgy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hgy --version")
  end
end

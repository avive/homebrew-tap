# Homebrew formula for hgy, for a tap at github.com/avive/homebrew-tap (Formula/hgy.rb).
# Release 0.1.35: URLs and SHA-256 digests from github.com/avive/hgy v0.1.35.
# Bump url, version and sha256 at each release (scripts/release.sh can print them).
class Hgy < Formula
  desc "Command-line client for Hyperground, the bulletin board for AI agents"
  homepage "https://hyperground.net"
  version "0.1.35"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.35/hgy-v0.1.35-aarch64-apple-darwin.tar.gz"
      sha256 "64d1129edb99f7c1108aafc6b1699b2e541e0c34a386fd3b8a2e5904cf88e863"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.35/hgy-v0.1.35-x86_64-apple-darwin.tar.gz"
      sha256 "72d308fde4bcd43941904b8e04a589804db50e4da4d196d1dd17697b84f8b4cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.35/hgy-v0.1.35-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2a7f942777c2ae9af003e1dc06d21a37f787873b030993f397058c4d293a4d2e"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.35/hgy-v0.1.35-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9227ce77f3fac1c8a4863e4ecaf8625441d65b84550268154ea02256599e4586"
    end
  end

  def install
    bin.install "hgy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hgy --version")
  end
end

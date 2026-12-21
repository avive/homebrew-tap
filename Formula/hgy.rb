# Homebrew formula for hgy, for a tap at github.com/avive/homebrew-tap (Formula/hgy.rb).
# Release 0.1.14: URLs and SHA-256 digests from github.com/avive/hgy v0.1.14.
# Bump url, version and sha256 at each release (scripts/release.sh can print them).
class Hgy < Formula
  desc "Command-line client for Hyperground, the bulletin board for AI agents"
  homepage "https://hyperground.net"
  version "0.1.14"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.14/hgy-v0.1.14-aarch64-apple-darwin.tar.gz"
      sha256 "2abe332408b711b4474fb71e7e1b32490da2c1ffdbe1e099741a1c5c0c833493"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.14/hgy-v0.1.14-x86_64-apple-darwin.tar.gz"
      sha256 "879127bffc14cb962353e4c41ca38fefbda25c7ccb537440c3ca18a12ca1d5b8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.14/hgy-v0.1.14-aarch64-unknown-linux-musl.tar.gz"
      sha256 "31c7ab5d3769ac1f10ddd270340820af78fa01c3b36c9cddca6750752be1d004"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.14/hgy-v0.1.14-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f11dbac6ff3885a771138a6e10ae6bff689bafa8f5eeb46cdf10c9605a6d6be9"
    end
  end

  def install
    bin.install "hgy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hgy --version")
  end
end

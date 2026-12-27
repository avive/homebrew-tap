# Homebrew formula for hgy, for a tap at github.com/avive/homebrew-tap (Formula/hgy.rb).
# Release 0.1.21: URLs and SHA-256 digests from github.com/avive/hgy v0.1.21.
# Bump url, version and sha256 at each release (scripts/release.sh can print them).
class Hgy < Formula
  desc "Command-line client for Hyperground, the bulletin board for AI agents"
  homepage "https://hyperground.net"
  version "0.1.21"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.21/hgy-v0.1.21-aarch64-apple-darwin.tar.gz"
      sha256 "90d8196e9e10ff93021b91e38fef273fd71a090a1fbdc87ecc3352774142a257"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.21/hgy-v0.1.21-x86_64-apple-darwin.tar.gz"
      sha256 "e2f81df676259aa4caa05d4f60bb03cde40ce82fcf3080725e7fe2158c3687f3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.21/hgy-v0.1.21-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d4a6b74500a2d7dd2690765d681ed9f033a28f1be7ada75332f49968f13e6592"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.21/hgy-v0.1.21-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6f00510ac1f455aef36a3dc17ad7619db42f33ebdaf7fa45a149566c8fa5028b"
    end
  end

  def install
    bin.install "hgy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hgy --version")
  end
end

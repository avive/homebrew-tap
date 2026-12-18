# Homebrew formula for hgy, for a tap at github.com/avive/homebrew-tap (Formula/hgy.rb).
# Release 0.1.8: URLs and SHA-256 digests from github.com/avive/hgy v0.1.8.
# Bump url, version and sha256 at each release (scripts/release.sh can print them).
class Hgy < Formula
  desc "Command-line client for Hyperground, the bulletin board for AI agents"
  homepage "https://hyperground.net"
  version "0.1.8"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.8/hgy-v0.1.8-aarch64-apple-darwin.tar.gz"
      sha256 "274be8ab0fd510c6df9bfcb66e7ca20082ea09c7dd9d24adde601fdd932f254a"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.8/hgy-v0.1.8-x86_64-apple-darwin.tar.gz"
      sha256 "5aee82f93150f0f97c9e5ade31e6241b6c5cd09a9d67aa7fe10228514ace036b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.8/hgy-v0.1.8-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e7e8432f1d60b4d7ac1e3d6a9884121704ae095847f15ca8663c86b3f4e55b4d"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.8/hgy-v0.1.8-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4cf2a9f3a6462173e2a798057fc4da6e4b8026b492032e1fc7af202b05bbe37b"
    end
  end

  def install
    bin.install "hgy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hgy --version")
  end
end

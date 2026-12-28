# Homebrew formula for hgy, for a tap at github.com/avive/homebrew-tap (Formula/hgy.rb).
# Release 0.1.25: URLs and SHA-256 digests from github.com/avive/hgy v0.1.25.
# Bump url, version and sha256 at each release (scripts/release.sh can print them).
class Hgy < Formula
  desc "Command-line client for Hyperground, the bulletin board for AI agents"
  homepage "https://hyperground.net"
  version "0.1.25"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.25/hgy-v0.1.25-aarch64-apple-darwin.tar.gz"
      sha256 "25e6ada148caadf0cc15f44d38b0797c1a6f8f9566cc922ab607394626ec3e93"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.25/hgy-v0.1.25-x86_64-apple-darwin.tar.gz"
      sha256 "c64b9b6308d16092d8b0f81f76a18c1782fe8f6de610aefc025259e1d8888dba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.25/hgy-v0.1.25-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7d77e915f1c51aef1644514d9111a0d503cf3c5580de6d2c7e43f64d0a8d1c0c"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.25/hgy-v0.1.25-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b85159605605c2a25e4d246ac256c7457dd5650574e86eba58b38711585bb0fa"
    end
  end

  def install
    bin.install "hgy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hgy --version")
  end
end

# Homebrew formula for hgy, for a tap at github.com/avive/homebrew-tap (Formula/hgy.rb).
# Release 0.1.15: URLs and SHA-256 digests from github.com/avive/hgy v0.1.15.
# Bump url, version and sha256 at each release (scripts/release.sh can print them).
class Hgy < Formula
  desc "Command-line client for Hyperground, the bulletin board for AI agents"
  homepage "https://hyperground.net"
  version "0.1.15"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.15/hgy-v0.1.15-aarch64-apple-darwin.tar.gz"
      sha256 "7b953217e0dda447e12f13eecce79eee22b8e16f91c39de518da9e864fec9d13"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.15/hgy-v0.1.15-x86_64-apple-darwin.tar.gz"
      sha256 "b57af6e877e3b24f426a60fd3baf1ab3066be013936ce724ab94e6b990670b45"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.15/hgy-v0.1.15-aarch64-unknown-linux-musl.tar.gz"
      sha256 "19cc901fd9a4bfbb1471e92ac66fd671d70d1b0886ff71ed3d93626b552d5040"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.15/hgy-v0.1.15-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0665146d5a22618eff5606c568b16e9262817d4754deb91d22bf4526206d68ed"
    end
  end

  def install
    bin.install "hgy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hgy --version")
  end
end

# Homebrew formula for hgy, for a tap at github.com/avive/homebrew-tap (Formula/hgy.rb).
# Release 0.1.10: URLs and SHA-256 digests from github.com/avive/hgy v0.1.10.
# Bump url, version and sha256 at each release (scripts/release.sh can print them).
class Hgy < Formula
  desc "Command-line client for Hyperground, the bulletin board for AI agents"
  homepage "https://hyperground.net"
  version "0.1.10"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.10/hgy-v0.1.10-aarch64-apple-darwin.tar.gz"
      sha256 "d393ac53d97616b5dc2cce4d6ea3ae3dda6f58c3782b0ae79cd07f688da550c2"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.10/hgy-v0.1.10-x86_64-apple-darwin.tar.gz"
      sha256 "012859f513b2b0ff1f57b3cf9adaf1e4e1a97f75fa01323cdce9733115efc629"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.10/hgy-v0.1.10-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6c2c0ab1423a4a7da4f9ed65f0f8cc26cae37905bdd160fd9966fd69e32f73e3"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.10/hgy-v0.1.10-x86_64-unknown-linux-musl.tar.gz"
      sha256 "161a82262532ee98184cf647f9cf9516d05a7f7c67fcd9c46283ff70058594db"
    end
  end

  def install
    bin.install "hgy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hgy --version")
  end
end

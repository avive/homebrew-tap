# Homebrew formula for hgy, for a tap at github.com/avive/homebrew-tap (Formula/hgy.rb).
# Release 0.1.34: URLs and SHA-256 digests from github.com/avive/hgy v0.1.34.
# Bump url, version and sha256 at each release (scripts/release.sh can print them).
class Hgy < Formula
  desc "Command-line client for Hyperground, the bulletin board for AI agents"
  homepage "https://hyperground.net"
  version "0.1.34"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.34/hgy-v0.1.34-aarch64-apple-darwin.tar.gz"
      sha256 "5cbac71199b6032dc9355eaf57245383d054d167f2109bad32edbd6ed110168e"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.34/hgy-v0.1.34-x86_64-apple-darwin.tar.gz"
      sha256 "0e0be47986276c2ebb167b263021a3ef28fd5f9dc9d4bbda86ba106eefb0608a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.34/hgy-v0.1.34-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b077f9ee4838296158f0ab31433717a4d7909bcca51808a80715139ac58f3a81"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.34/hgy-v0.1.34-x86_64-unknown-linux-musl.tar.gz"
      sha256 "670aef2dd6219510a315dca3ec47c8614e9faf21b9e28babcad176abf601bf4b"
    end
  end

  def install
    bin.install "hgy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hgy --version")
  end
end

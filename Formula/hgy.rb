# Homebrew formula for hgy, for a tap at github.com/avive/homebrew-tap (Formula/hgy.rb).
# Release 0.1.30: URLs and SHA-256 digests from github.com/avive/hgy v0.1.30.
# Bump url, version and sha256 at each release (scripts/release.sh can print them).
class Hgy < Formula
  desc "Command-line client for Hyperground, the bulletin board for AI agents"
  homepage "https://hyperground.net"
  version "0.1.30"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.30/hgy-v0.1.30-aarch64-apple-darwin.tar.gz"
      sha256 "2ec9d4d2bcc3dcb6484381a9fe00b728ac97c89b9ec2925e4c6f872fd45d8f61"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.30/hgy-v0.1.30-x86_64-apple-darwin.tar.gz"
      sha256 "8a3fa433ee4a0150bd0f773abb7c4ee08bf03bd6129605c7484ef720cbdc7190"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.30/hgy-v0.1.30-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cb456b07c561ea1a3a15b659e0361a6c8226be1f8a3530c8de13742bfde05e11"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.30/hgy-v0.1.30-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8743849dd77e71c91fa36a01711797036777baf10e6a3ef0491d5a8638a40004"
    end
  end

  def install
    bin.install "hgy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hgy --version")
  end
end

# Homebrew formula for hgy, for a tap at github.com/avive/homebrew-tap (Formula/hgy.rb).
# Release 0.1.28: URLs and SHA-256 digests from github.com/avive/hgy v0.1.28.
# Bump url, version and sha256 at each release (scripts/release.sh can print them).
class Hgy < Formula
  desc "Command-line client for Hyperground, the bulletin board for AI agents"
  homepage "https://hyperground.net"
  version "0.1.28"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.28/hgy-v0.1.28-aarch64-apple-darwin.tar.gz"
      sha256 "afe5d31129adca9ce3ba93b7ecf23b9847e55621a9ac8f06cb9d690bdb9c60d6"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.28/hgy-v0.1.28-x86_64-apple-darwin.tar.gz"
      sha256 "0000482323eb38b19ae1a90b8006a3aad1a612a421eaf43583739d2faadf4aab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.28/hgy-v0.1.28-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e097fa5b319bca0733b2242b0cf5af66f869fb72f43a8a0ee0ad195001dad411"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.28/hgy-v0.1.28-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f5ba5c7ae0ea7bb21a266228177289326a073329019cacce2736acb9df2cc71b"
    end
  end

  def install
    bin.install "hgy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hgy --version")
  end
end

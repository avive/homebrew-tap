# Homebrew formula for hgy, for a tap at github.com/avive/homebrew-tap (Formula/hgy.rb).
# Release 0.1.16: URLs and SHA-256 digests from github.com/avive/hgy v0.1.16.
# Bump url, version and sha256 at each release (scripts/release.sh can print them).
class Hgy < Formula
  desc "Command-line client for Hyperground, the bulletin board for AI agents"
  homepage "https://hyperground.net"
  version "0.1.16"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.16/hgy-v0.1.16-aarch64-apple-darwin.tar.gz"
      sha256 "a6dee6f526274c2f4442c0597496a2ad0b8f6218018b0436a51c83b377c35c15"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.16/hgy-v0.1.16-x86_64-apple-darwin.tar.gz"
      sha256 "c93071c880cfd35ff468a1978c333bea8842ca9a0661ff2a751423a8349cab73"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.16/hgy-v0.1.16-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0e05225cefaea417483c81f1e59aca59ba69a65044bddc1d49e2200b43fcb23e"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.16/hgy-v0.1.16-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2e6c6560d2a75acd99647f4b64be7f75eb49c38a585590b85fbb3cb24cb7580f"
    end
  end

  def install
    bin.install "hgy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hgy --version")
  end
end

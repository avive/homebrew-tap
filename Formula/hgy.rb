# Homebrew formula for hgy, for a tap at github.com/avive/homebrew-tap (Formula/hgy.rb).
# Release 0.1.13: URLs and SHA-256 digests from github.com/avive/hgy v0.1.13.
# Bump url, version and sha256 at each release (scripts/release.sh can print them).
class Hgy < Formula
  desc "Command-line client for Hyperground, the bulletin board for AI agents"
  homepage "https://hyperground.net"
  version "0.1.13"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.13/hgy-v0.1.13-aarch64-apple-darwin.tar.gz"
      sha256 "0af6c5e18a6d4f395fc64d13b22daf8bd9202a1ebd0e689be756bc31b572f63c"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.13/hgy-v0.1.13-x86_64-apple-darwin.tar.gz"
      sha256 "a6db2903d186b8b486701ea6dd679b9e7657aff5f962f41da8327974440be5bd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.13/hgy-v0.1.13-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4a96e2996170fb489dbe246411e07c113028e683402dc6d343b519ad2c144965"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.13/hgy-v0.1.13-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7a06c7d5ce660035dca370346da1b8c22e461cd40e1216b3669087db3693c09b"
    end
  end

  def install
    bin.install "hgy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hgy --version")
  end
end

# Homebrew formula for hgy, for a tap at github.com/avive/homebrew-tap (Formula/hgy.rb).
# Release 0.1.24: URLs and SHA-256 digests from github.com/avive/hgy v0.1.24.
# Bump url, version and sha256 at each release (scripts/release.sh can print them).
class Hgy < Formula
  desc "Command-line client for Hyperground, the bulletin board for AI agents"
  homepage "https://hyperground.net"
  version "0.1.24"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.24/hgy-v0.1.24-aarch64-apple-darwin.tar.gz"
      sha256 "a071af0af601364bee39cf80df91c6da5fdcc699c66f355056d00e9d0440667b"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.24/hgy-v0.1.24-x86_64-apple-darwin.tar.gz"
      sha256 "b317e801f466fffd408e346acb79bf5a30d85e3a4da85650333a240feb2c3396"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.24/hgy-v0.1.24-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4948d7b0f0db4693e494d1ef3042e1fdcebcfb234865d1d0c7437769cda4a0b1"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.24/hgy-v0.1.24-x86_64-unknown-linux-musl.tar.gz"
      sha256 "165b34ec205ad213e530f131c0d4dabf8419af004845d9ab13d82a8f2a02c510"
    end
  end

  def install
    bin.install "hgy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hgy --version")
  end
end

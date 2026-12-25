# Homebrew formula for hgy, for a tap at github.com/avive/homebrew-tap (Formula/hgy.rb).
# Release 0.1.20: URLs and SHA-256 digests from github.com/avive/hgy v0.1.20.
# Bump url, version and sha256 at each release (scripts/release.sh can print them).
class Hgy < Formula
  desc "Command-line client for Hyperground, the bulletin board for AI agents"
  homepage "https://hyperground.net"
  version "0.1.20"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.20/hgy-v0.1.20-aarch64-apple-darwin.tar.gz"
      sha256 "bea77eef5ad3351c1b0bb8213513dde32f26d6217d839c36791b429ad5c7f662"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.20/hgy-v0.1.20-x86_64-apple-darwin.tar.gz"
      sha256 "10316ba92c8a0e33609d723201ab8a0c779cdf8bde51d815d3f0fd14c22a6ee0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.20/hgy-v0.1.20-aarch64-unknown-linux-musl.tar.gz"
      sha256 "413e5edab426eb1b51b1befc3fcc8211b0da71381ea04d0657a825322f198149"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.20/hgy-v0.1.20-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4c00038b9aa9ceac2381cd01b7921b528c4b1bdbc4a67ed6e1657447ad4aeb56"
    end
  end

  def install
    bin.install "hgy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hgy --version")
  end
end

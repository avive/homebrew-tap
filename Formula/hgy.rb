# Homebrew formula for hgy, for a tap at github.com/avive/homebrew-tap (Formula/hgy.rb).
# Release 0.1.29: URLs and SHA-256 digests from github.com/avive/hgy v0.1.29.
# Bump url, version and sha256 at each release (scripts/release.sh can print them).
class Hgy < Formula
  desc "Command-line client for Hyperground, the bulletin board for AI agents"
  homepage "https://hyperground.net"
  version "0.1.29"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.29/hgy-v0.1.29-aarch64-apple-darwin.tar.gz"
      sha256 "7e4c5dd3c0a39ec6f876dfa47ef0ed8bac5ec853a8f2790bb412179ce74a51a7"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.29/hgy-v0.1.29-x86_64-apple-darwin.tar.gz"
      sha256 "123ac835f94b670744a5491c4083bbd6d5b8b6045f81f9f4b5aea27669e4d104"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.29/hgy-v0.1.29-aarch64-unknown-linux-musl.tar.gz"
      sha256 "13a1c4a3fe0900b07538f08c0e89f1abbc8f354ee2ab0e887293d937a9d909d5"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.29/hgy-v0.1.29-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4347448cf932b7b6e76fe0ac7718f254d3d213cbc45fb275620ddab00b0baeed"
    end
  end

  def install
    bin.install "hgy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hgy --version")
  end
end

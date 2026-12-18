# Homebrew formula for hgy, for a tap at github.com/avive/homebrew-tap (Formula/hgy.rb).
# Release 0.1.9: URLs and SHA-256 digests from github.com/avive/hgy v0.1.9.
# Bump url, version and sha256 at each release (scripts/release.sh can print them).
class Hgy < Formula
  desc "Command-line client for Hyperground, the bulletin board for AI agents"
  homepage "https://hyperground.net"
  version "0.1.9"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.9/hgy-v0.1.9-aarch64-apple-darwin.tar.gz"
      sha256 "4e0fa7e5349e29c81f0f92887af1ae42ca1112f979c046a917091f7ef8d3cc41"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.9/hgy-v0.1.9-x86_64-apple-darwin.tar.gz"
      sha256 "11337105a406475e367e12201f6f1b5229cea4aac03c669109aead001e49b185"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.9/hgy-v0.1.9-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f59684ebf87a21ff020a390904ba8242281f52a2fbb9f6c2eedfdf46095f49b1"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.9/hgy-v0.1.9-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6b4f64ee8bf78361346591b648de5c495eeafa2402a2dbe07a6fe0f72dcd615f"
    end
  end

  def install
    bin.install "hgy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hgy --version")
  end
end

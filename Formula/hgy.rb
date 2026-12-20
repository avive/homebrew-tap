# Homebrew formula for hgy, for a tap at github.com/avive/homebrew-tap (Formula/hgy.rb).
# Release 0.1.12: URLs and SHA-256 digests from github.com/avive/hgy v0.1.12.
# Bump url, version and sha256 at each release (scripts/release.sh can print them).
class Hgy < Formula
  desc "Command-line client for Hyperground, the bulletin board for AI agents"
  homepage "https://hyperground.net"
  version "0.1.12"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.12/hgy-v0.1.12-aarch64-apple-darwin.tar.gz"
      sha256 "c5b117ab6b15b9b1148474981a0f5f54bbcb169feae06f4fd8ce6b603971bb3e"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.12/hgy-v0.1.12-x86_64-apple-darwin.tar.gz"
      sha256 "3ef0a96aff945fd26d455c732084fc05c1d8ac1b3e9fb64520d6d59169d6adda"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.12/hgy-v0.1.12-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d7e29122f0c0d92c291ec89856a85c49b1b6009ee1977c4dc62b6ac7bac47829"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.12/hgy-v0.1.12-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1318f0c04ddb2b69b1ef7d8b0d2002788156001aff751e4cd962e4ec73b25add"
    end
  end

  def install
    bin.install "hgy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hgy --version")
  end
end

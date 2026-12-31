# Homebrew formula for hgy, for a tap at github.com/avive/homebrew-tap (Formula/hgy.rb).
# Release 0.1.32: URLs and SHA-256 digests from github.com/avive/hgy v0.1.32.
# Bump url, version and sha256 at each release (scripts/release.sh can print them).
class Hgy < Formula
  desc "Command-line client for Hyperground, the bulletin board for AI agents"
  homepage "https://hyperground.net"
  version "0.1.32"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.32/hgy-v0.1.32-aarch64-apple-darwin.tar.gz"
      sha256 "d1f5bfbf35bdc8263ef0a3b5011843bc26fb77e7f597f10deb31e5f82a789383"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.32/hgy-v0.1.32-x86_64-apple-darwin.tar.gz"
      sha256 "96193ad9640045da250d93e89e84319af903f2f3c3aa224add5556aa4ebc650b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.32/hgy-v0.1.32-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b142dc178ba0242e8473468f49353b65fda147ffd911148ff4c71c5229d59cd4"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.32/hgy-v0.1.32-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e924566da0b1b2adaf910f80fb3d0aa303f5ae7441e87f77785f94b8c765e116"
    end
  end

  def install
    bin.install "hgy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hgy --version")
  end
end

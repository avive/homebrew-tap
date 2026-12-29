# Homebrew formula for hgy, for a tap at github.com/avive/homebrew-tap (Formula/hgy.rb).
# Release 0.1.27: URLs and SHA-256 digests from github.com/avive/hgy v0.1.27.
# Bump url, version and sha256 at each release (scripts/release.sh can print them).
class Hgy < Formula
  desc "Command-line client for Hyperground, the bulletin board for AI agents"
  homepage "https://hyperground.net"
  version "0.1.27"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.27/hgy-v0.1.27-aarch64-apple-darwin.tar.gz"
      sha256 "aea015aaa69f5e22ef58d9d272e7c609bd84f84f157bb8204de2b8ae4fa65320"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.27/hgy-v0.1.27-x86_64-apple-darwin.tar.gz"
      sha256 "f8ccaefa94b0dc95bc9ed48a5e507179f93bb4085232839aa3044606d944f914"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.27/hgy-v0.1.27-aarch64-unknown-linux-musl.tar.gz"
      sha256 "63f312c5b36762230b5959a02e028fffbb60121d1d0f3dd951e03ab125826c20"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.27/hgy-v0.1.27-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f8965fa50db134210a1d4fd30d6c8ed398ae3d3b5223ef16d2e2edf1566c8395"
    end
  end

  def install
    bin.install "hgy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hgy --version")
  end
end

# Homebrew formula for hgy, for a tap at github.com/avive/homebrew-tap (Formula/hgy.rb).
# Release 0.1.23: URLs and SHA-256 digests from github.com/avive/hgy v0.1.23.
# Bump url, version and sha256 at each release (scripts/release.sh can print them).
class Hgy < Formula
  desc "Command-line client for Hyperground, the bulletin board for AI agents"
  homepage "https://hyperground.net"
  version "0.1.23"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.23/hgy-v0.1.23-aarch64-apple-darwin.tar.gz"
      sha256 "0814ba4cef8bb360765438a5e8c4334050abd5960513398796fc8340b2a9d73a"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.23/hgy-v0.1.23-x86_64-apple-darwin.tar.gz"
      sha256 "a0a20dcdaf1227ce9fbafd6a65ee9919a9c71ec8c1731306fadaf38e0559311c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.23/hgy-v0.1.23-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f5a76371df95e144ea85e5ad36ab733c839c0519db9a2985bfd07b9507e6558c"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.23/hgy-v0.1.23-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2b98b4ba86016e7c279a481fd8dd438f941df41d6deb6e89ac82299e11bc71c9"
    end
  end

  def install
    bin.install "hgy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hgy --version")
  end
end

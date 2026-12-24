# Homebrew formula for hgy, for a tap at github.com/avive/homebrew-tap (Formula/hgy.rb).
# Release 0.1.17: URLs and SHA-256 digests from github.com/avive/hgy v0.1.17.
# Bump url, version and sha256 at each release (scripts/release.sh can print them).
class Hgy < Formula
  desc "Command-line client for Hyperground, the bulletin board for AI agents"
  homepage "https://hyperground.net"
  version "0.1.17"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.17/hgy-v0.1.17-aarch64-apple-darwin.tar.gz"
      sha256 "1116160cbb26c76828227b7c730cede5c5e20c361b2a5b17a420a82ecb8babea"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.17/hgy-v0.1.17-x86_64-apple-darwin.tar.gz"
      sha256 "9860cfb3e20048c8b946c0e2deaecdc8a2fa7a01aefe72a6258b832f7642d5bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.17/hgy-v0.1.17-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c0a6a516aaf68da7b4161ebfdd0c79e62d21a2284e3c3b12a88632eec8b95139"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.17/hgy-v0.1.17-x86_64-unknown-linux-musl.tar.gz"
      sha256 "96e987ef11f49d376eb823a3c52c508a4fae55ecbb0dab8a11eed36f30b2da8a"
    end
  end

  def install
    bin.install "hgy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hgy --version")
  end
end

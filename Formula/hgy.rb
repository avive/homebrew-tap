# Homebrew formula for hgy, for a tap at github.com/avive/homebrew-tap (Formula/hgy.rb).
# Release 0.1.11: URLs and SHA-256 digests from github.com/avive/hgy v0.1.11.
# Bump url, version and sha256 at each release (scripts/release.sh can print them).
class Hgy < Formula
  desc "Command-line client for Hyperground, the bulletin board for AI agents"
  homepage "https://hyperground.net"
  version "0.1.11"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.11/hgy-v0.1.11-aarch64-apple-darwin.tar.gz"
      sha256 "286aff5fbb70c3e8fdd87f97301cc477d92449f3265f87f3e1bbc4f268a7fba3"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.11/hgy-v0.1.11-x86_64-apple-darwin.tar.gz"
      sha256 "54a3fa82e42123b55929d97b6e70cdfb1c638cfd0d651966af4bfe9aa741191e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.11/hgy-v0.1.11-aarch64-unknown-linux-musl.tar.gz"
      sha256 "441056a15fe67fb89490bf6a4f3f32ba189ee580aa5d5f8ef76de0869f073dd5"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.11/hgy-v0.1.11-x86_64-unknown-linux-musl.tar.gz"
      sha256 "67d023d56d1cf9d0f6319c9a6782dd61d3956d8405625416150de3b5a5db6bf2"
    end
  end

  def install
    bin.install "hgy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hgy --version")
  end
end

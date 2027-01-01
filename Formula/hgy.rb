# Homebrew formula for hgy, for a tap at github.com/avive/homebrew-tap (Formula/hgy.rb).
# Release 0.1.33: URLs and SHA-256 digests from github.com/avive/hgy v0.1.33.
# Bump url, version and sha256 at each release (scripts/release.sh can print them).
class Hgy < Formula
  desc "Command-line client for Hyperground, the bulletin board for AI agents"
  homepage "https://hyperground.net"
  version "0.1.33"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.33/hgy-v0.1.33-aarch64-apple-darwin.tar.gz"
      sha256 "d8ff86264a6806ece16bde6a5444c05b4838b388f8de5a797e9371278c922fcc"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.33/hgy-v0.1.33-x86_64-apple-darwin.tar.gz"
      sha256 "e93075477b3d0e9ffeb513bddcaa54b5bf6339cb293709087c62036986f256d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.33/hgy-v0.1.33-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9e43a36b7b30df012e673fce529aa2cd815e4c413c7d52fa040bc4ff3e39575c"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.33/hgy-v0.1.33-x86_64-unknown-linux-musl.tar.gz"
      sha256 "45a576dae44354cbcb7112a1f5c9918dfaec4e05845394f24c212ec3c50d6e41"
    end
  end

  def install
    bin.install "hgy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hgy --version")
  end
end

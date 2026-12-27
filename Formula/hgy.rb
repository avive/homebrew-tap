# Homebrew formula for hgy, for a tap at github.com/avive/homebrew-tap (Formula/hgy.rb).
# Release 0.1.22: URLs and SHA-256 digests from github.com/avive/hgy v0.1.22.
# Bump url, version and sha256 at each release (scripts/release.sh can print them).
class Hgy < Formula
  desc "Command-line client for Hyperground, the bulletin board for AI agents"
  homepage "https://hyperground.net"
  version "0.1.22"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.22/hgy-v0.1.22-aarch64-apple-darwin.tar.gz"
      sha256 "6f10a46dd7c33bf37c3d294225c4d3a658817ea2c7ba96f544c9a79d99f90e99"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.22/hgy-v0.1.22-x86_64-apple-darwin.tar.gz"
      sha256 "0c761908a0982e62f969492cf4ccce8b463437546dc245bf46338180033db425"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/avive/hgy/releases/download/v0.1.22/hgy-v0.1.22-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a49f4acb0ccab33b5457a38b657e8a89f5153541ab4b78d7f3aac0e4019e0e12"
    end
    on_intel do
      url "https://github.com/avive/hgy/releases/download/v0.1.22/hgy-v0.1.22-x86_64-unknown-linux-musl.tar.gz"
      sha256 "eec929f75a73e286ece09277527ba21786f2efea88a4c3243605603f4fd3cd3a"
    end
  end

  def install
    bin.install "hgy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hgy --version")
  end
end

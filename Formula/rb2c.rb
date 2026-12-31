# Made by packaging/release.rb of rb2c. A change here is lost in the next release.
class Rb2c < Formula
  desc "One file from a Ruby script or app, with its calculations in C"
  homepage "https://github.com/thadeu/rb2c"
  version "0.1.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/thadeu/rb2c/releases/download/v0.1.0/rb2c-v0.1.0-darwin-arm64.tar.gz"
      sha256 "83e80b5c815eb800c25649a4f13532c45b24b6d2ed39e885ebb19c4ae0e10840"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thadeu/rb2c/releases/download/v0.1.0/rb2c-v0.1.0-linux-arm64.tar.gz"
      sha256 "009aa7fd6b95fd8f2619d3d105293714e5ea4f18b1b5214b6e86f409336dc70b"
    end
    on_intel do
      url "https://github.com/thadeu/rb2c/releases/download/v0.1.0/rb2c-v0.1.0-linux-amd64.tar.gz"
      sha256 "707b0bbdbc0a9fe62693d71d62222f75f7232b8f7a41ec16ac2a7575b3f08f64"
    end
  end

  def install
    bin.install "rb2c"
  end

  def caveats
    <<~TEXT
      rb2c needs Ruby 4.0 or newer to build. `rb2c check` and `rb2c audit` work without it.
      It needs Docker only to build for a Linux that is not this machine.
    TEXT
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rb2c version")
  end
end

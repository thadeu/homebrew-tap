# Made by packaging/release.rb of rb2c. A change here is lost in the next release.
class Rb2c < Formula
  desc "One file from a Ruby script or app, with its calculations in C"
  homepage "https://github.com/thadeu/rb2c"
  version "0.1.2"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/thadeu/rb2c/releases/download/v0.1.2/rb2c-v0.1.2-darwin-arm64.tar.gz"
      sha256 "347cdd17f4d314ac34a1efe42fb3b7010b9f2a18901cee40a2a7fa8bf1640b64"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thadeu/rb2c/releases/download/v0.1.2/rb2c-v0.1.2-linux-arm64.tar.gz"
      sha256 "0f503063df785797632b57f6f84077be11ca6cc2b15027ee4100a38071451924"
    end
    on_intel do
      url "https://github.com/thadeu/rb2c/releases/download/v0.1.2/rb2c-v0.1.2-linux-amd64.tar.gz"
      sha256 "88c077f5d83ca3ab5d2b6ab77ca920a3f8567c9acf8623c92565467d7798891e"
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

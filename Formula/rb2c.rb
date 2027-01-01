# Made by packaging/release.rb of rb2c. A change here is lost in the next release.
class Rb2c < Formula
  desc "One file from a Ruby script or app, with its calculations in C"
  homepage "https://github.com/thadeu/rb2c"
  version "0.1.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/thadeu/rb2c/releases/download/v0.1.1/rb2c-v0.1.1-darwin-arm64.tar.gz"
      sha256 "56548d6a6fccb086da128a328b63c6444b305be3fbd04794d69be37bcef23602"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thadeu/rb2c/releases/download/v0.1.1/rb2c-v0.1.1-linux-arm64.tar.gz"
      sha256 "689f6f68d51e1806e33eedd166cb2f8718da23a06c029a303063b6a08fdd552e"
    end
    on_intel do
      url "https://github.com/thadeu/rb2c/releases/download/v0.1.1/rb2c-v0.1.1-linux-amd64.tar.gz"
      sha256 "e2acf6a266ab567079bae01bf82f3f0138a0341e3f4cc736f0a687b35e21c721"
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

class Botrange < Formula
  desc "Test bot defenses and see which automated visitors a site lets through"
  homepage "https://github.com/WebDecoy/botrange"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.91.1/botrange_0.91.1_darwin_arm64.tar.gz"
      sha256 "f574927b422dc65f5c4edbf2c12f9d4031c37330178e20ed51ab398e9f6bd497"
    end
    on_intel do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.91.1/botrange_0.91.1_darwin_amd64.tar.gz"
      sha256 "215d571e39b3ac8f30d4da0026a89a619f3aa10b45e94ec978ccd595741c1b3a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.91.1/botrange_0.91.1_linux_arm64.tar.gz"
      sha256 "34b15d8bbc23c2b00574446d065d32552d764b4338f67ce6f76d0900387c116e"
    end
    on_intel do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.91.1/botrange_0.91.1_linux_amd64.tar.gz"
      sha256 "7bcafe9135e40cb49dd9c2d6ab9f2b4d795d73f571c04b750b2b9e1882b3f756"
    end
  end

  def install
    bin.install "botrange"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/botrange version")
  end
end

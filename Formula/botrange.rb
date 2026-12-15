class Botrange < Formula
  desc "Test bot defenses and see which automated visitors a site lets through"
  homepage "https://github.com/WebDecoy/botrange"
  version "0.2.0-alpha.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.2.0-alpha.4/botrange_0.2.0-alpha.4_darwin_arm64.tar.gz"
      sha256 "5de1ec3acab99c0ff6f7331a28c7e16ad0c143eeb32ecb93aaf7acab14412814"
    end
    on_intel do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.2.0-alpha.4/botrange_0.2.0-alpha.4_darwin_amd64.tar.gz"
      sha256 "6aa217e7dd193a1091eb3d58650e00d0ce0b3b6e3e8c1e5cab2db08a81d8f4c6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.2.0-alpha.4/botrange_0.2.0-alpha.4_linux_arm64.tar.gz"
      sha256 "023ddc5d55efe4dd60c46c484f5eabdee9d442b1dff0a4fa45741982ebd12b97"
    end
    on_intel do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.2.0-alpha.4/botrange_0.2.0-alpha.4_linux_amd64.tar.gz"
      sha256 "22b680b95d93b594650777f0c56ec27dedccb683bfbc86ed94cfe1455a8c8379"
    end
  end

  def install
    bin.install "botrange"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/botrange version")
  end
end

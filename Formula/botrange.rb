class Botrange < Formula
  desc "Test bot defenses and see which automated visitors a site lets through"
  homepage "https://github.com/WebDecoy/botrange"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.9.0/botrange_0.9.0_darwin_arm64.tar.gz"
      sha256 "3674247ba9645e4bee221c03a61cf226f0cd2e3eb4c1a31cb9da2c886748347d"
    end
    on_intel do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.9.0/botrange_0.9.0_darwin_amd64.tar.gz"
      sha256 "e6b70c1b32aadadc480936a35b84be952f0e46a13281132c66d95fad192dc025"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.9.0/botrange_0.9.0_linux_arm64.tar.gz"
      sha256 "9fc9df1272da3a4caf86d4fb6a0af57788010aeec3be3dc2572876995750d2d5"
    end
    on_intel do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.9.0/botrange_0.9.0_linux_amd64.tar.gz"
      sha256 "2d5953c582ede5f0dc3e88cab800c62749f308f4c79c8318222b573481a15880"
    end
  end

  def install
    bin.install "botrange"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/botrange version")
  end
end

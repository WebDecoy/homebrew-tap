class Botrange < Formula
  desc "Test bot defenses and see which automated visitors a site lets through"
  homepage "https://github.com/WebDecoy/botrange"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.92.0/botrange_0.92.0_darwin_arm64.tar.gz"
      sha256 "6fb9b560e856e1f2ec30950a5c0e85f79435b736e199ed3d07c9c134832e03f2"
    end
    on_intel do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.92.0/botrange_0.92.0_darwin_amd64.tar.gz"
      sha256 "8487da42d11e22bf0b3ea1d9e3464e671f363e2625ea23ecccdfc53292e7413f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.92.0/botrange_0.92.0_linux_arm64.tar.gz"
      sha256 "2864c6cdef7bb5519c17c22075fea4081a725dcdbe2dcac2a4d07e202d102d26"
    end
    on_intel do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.92.0/botrange_0.92.0_linux_amd64.tar.gz"
      sha256 "9d782fa09642af463015a81cfcb6787c826029442e55b0732d40efbdab74038b"
    end
  end

  def install
    bin.install "botrange"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/botrange version")
  end
end

class Botrange < Formula
  desc "Test bot defenses and see which automated visitors a site lets through"
  homepage "https://github.com/WebDecoy/botrange"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.4.0/botrange_0.4.0_darwin_arm64.tar.gz"
      sha256 "04c0bc30fb90440de5bf967652aafa12d114627a554a40e12f4763472490db0c"
    end
    on_intel do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.4.0/botrange_0.4.0_darwin_amd64.tar.gz"
      sha256 "c8989e9010a0e1b55394c82d34f7964b529e35810c8c1cb51f234418193ed1ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.4.0/botrange_0.4.0_linux_arm64.tar.gz"
      sha256 "e59d484fff9442902642d8faf7feb63dc07d1ed258255d83bd3bf57951e59578"
    end
    on_intel do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.4.0/botrange_0.4.0_linux_amd64.tar.gz"
      sha256 "2b831f2ff238747adc9093fd32ddec9fae2a50366f5e3d0c91db833cec7d4a22"
    end
  end

  def install
    bin.install "botrange"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/botrange version")
  end
end

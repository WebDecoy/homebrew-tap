class Botrange < Formula
  desc "Test bot defenses and see which automated visitors a site lets through"
  homepage "https://github.com/WebDecoy/botrange"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.5.0/botrange_0.5.0_darwin_arm64.tar.gz"
      sha256 "143840fd3636860c6502affc355b0533ef38ac652fdc86be21ed72c460ddbd61"
    end
    on_intel do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.5.0/botrange_0.5.0_darwin_amd64.tar.gz"
      sha256 "b38bf1cabe527a2689e372b68070635b388043e056ece215a28e7ede3fd9b450"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.5.0/botrange_0.5.0_linux_arm64.tar.gz"
      sha256 "2e6dc81c3d3099a1ec9f07d97fd94bfd02f085447c7d2f802fdabfbe59aa41f1"
    end
    on_intel do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.5.0/botrange_0.5.0_linux_amd64.tar.gz"
      sha256 "371f9aac417c2f6467f6052837429b33d81e7447da216c785a122ecf4244f674"
    end
  end

  def install
    bin.install "botrange"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/botrange version")
  end
end

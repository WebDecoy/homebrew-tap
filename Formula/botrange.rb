class Botrange < Formula
  desc "Test bot defenses and see which automated visitors a site lets through"
  homepage "https://github.com/WebDecoy/botrange"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.2.0/botrange_0.2.0_darwin_arm64.tar.gz"
      sha256 "428b70b5a0616b6ab0373f3fa0d3bd6e785bca376f784d657f75d7a18089a058"
    end
    on_intel do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.2.0/botrange_0.2.0_darwin_amd64.tar.gz"
      sha256 "f0059718b42c39f3ddf3c7196ee76e6f085c09be5db59a25551cbd40dad085fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.2.0/botrange_0.2.0_linux_arm64.tar.gz"
      sha256 "170229e0b186efd00d03dbf28f5b7fba69a83786b745d314ce04d7e87c1ae2d2"
    end
    on_intel do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.2.0/botrange_0.2.0_linux_amd64.tar.gz"
      sha256 "6b74258ae02e1d2155982d4e418a15d45ad136909695e1500e3ab7798ef97b57"
    end
  end

  def install
    bin.install "botrange"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/botrange version")
  end
end

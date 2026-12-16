class Botrange < Formula
  desc "Test bot defenses and see which automated visitors a site lets through"
  homepage "https://github.com/WebDecoy/botrange"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.2.1/botrange_0.2.1_darwin_arm64.tar.gz"
      sha256 "1f331d9fc8adb5347ecaa631a6bd3877f7cd99dd0507593f06dc7292add03c03"
    end
    on_intel do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.2.1/botrange_0.2.1_darwin_amd64.tar.gz"
      sha256 "ab19d056df75f79f2bd76009a3c07289206554cb49375c8fd17d17d83743fb4e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.2.1/botrange_0.2.1_linux_arm64.tar.gz"
      sha256 "b4f630bf096d981b4e7707a1c50dc4dac19f54dbb7beaf846a088318248164c0"
    end
    on_intel do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.2.1/botrange_0.2.1_linux_amd64.tar.gz"
      sha256 "44f2d30c6b39c3dfe31c90cd0f19a6130c6d4e2fce48d3a8fa37a2ea59e77e95"
    end
  end

  def install
    bin.install "botrange"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/botrange version")
  end
end

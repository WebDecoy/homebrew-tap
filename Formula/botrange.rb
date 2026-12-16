class Botrange < Formula
  desc "Test bot defenses and see which automated visitors a site lets through"
  homepage "https://github.com/WebDecoy/botrange"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.2.0-alpha.5/botrange_0.2.0-alpha.5_darwin_arm64.tar.gz"
      sha256 "8195cb60201d80135a2a1c3ed93cf62fb69fd966921a32527a65375c1c930d63"
    end
    on_intel do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.2.0-alpha.5/botrange_0.2.0-alpha.5_darwin_amd64.tar.gz"
      sha256 "c226389c18a8e40153eb2939c9070a507e0f8159dec4344aa3cfa8d755aaa4cb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.2.0-alpha.5/botrange_0.2.0-alpha.5_linux_arm64.tar.gz"
      sha256 "a7c869fbb4756558ce8c955544e90ae7d25a92a6ba82933186d5e5fc0378721b"
    end
    on_intel do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.2.0-alpha.5/botrange_0.2.0-alpha.5_linux_amd64.tar.gz"
      sha256 "d4698f3b4b0d87440591861ac90928152ead0405c7f8b2b04dbc27992c0fba9e"
    end
  end

  def install
    bin.install "botrange"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/botrange version")
  end
end

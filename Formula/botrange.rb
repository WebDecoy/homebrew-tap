class Botrange < Formula
  desc "Test bot defenses and see which automated visitors a site lets through"
  homepage "https://github.com/WebDecoy/botrange"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.91.0/botrange_0.91.0_darwin_arm64.tar.gz"
      sha256 "e5bc4b93347208a4c4ef0be2d38e122184ef74f0cdbfa3c10073c18f5f90c816"
    end
    on_intel do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.91.0/botrange_0.91.0_darwin_amd64.tar.gz"
      sha256 "90495eecbcd01da554f9b02bee2263e6a5125e7cb2c63da52b99a80f610cf0f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.91.0/botrange_0.91.0_linux_arm64.tar.gz"
      sha256 "c8b39266b2782e2d7187ed43ae47bb621f6e79cf226db14ff19154bb0b6029e4"
    end
    on_intel do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.91.0/botrange_0.91.0_linux_amd64.tar.gz"
      sha256 "cc0e42d6e7f1d611aa69768912180aff25250f67602874bb89a6ef9cde791fec"
    end
  end

  def install
    bin.install "botrange"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/botrange version")
  end
end

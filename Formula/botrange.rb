class Botrange < Formula
  desc "Test bot defenses and see which automated visitors a site lets through"
  homepage "https://github.com/WebDecoy/botrange"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.3.0/botrange_0.3.0_darwin_arm64.tar.gz"
      sha256 "9cee7a0308eaf981e0cd582c72bfaa28fac99c97908d4bdce88b909b8702179d"
    end
    on_intel do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.3.0/botrange_0.3.0_darwin_amd64.tar.gz"
      sha256 "341a3ccf170d376758061e4f741c7b5312f43fa908d69f1456c2559877a4b69d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.3.0/botrange_0.3.0_linux_arm64.tar.gz"
      sha256 "cb28fd1b025f5411c32c7c7bc774d128b8fbfc43eb9d273bb6395c9f77154ca0"
    end
    on_intel do
      url "https://github.com/WebDecoy/botrange/releases/download/v0.3.0/botrange_0.3.0_linux_amd64.tar.gz"
      sha256 "10406c1ab4d1ffed5d92a00bb82cb3be3ce699aca98c8935642b6e4e7e27c5cd"
    end
  end

  def install
    bin.install "botrange"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/botrange version")
  end
end

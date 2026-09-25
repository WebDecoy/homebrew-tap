class Webdecoy < Formula
  desc "Sign in to WebDecoy and run its MCP server locally for AI assistants"
  homepage "https://github.com/WebDecoy/cli"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/WebDecoy/cli/releases/download/v0.1.0/webdecoy_0.1.0_darwin_arm64.tar.gz"
      sha256 "824f26a1d7dd19346a1b35beabd80c8e3cdbea27b89e14cfcfbaf9b51a18e557"
    end
    on_intel do
      url "https://github.com/WebDecoy/cli/releases/download/v0.1.0/webdecoy_0.1.0_darwin_amd64.tar.gz"
      sha256 "fc73447f3ee4cf7697d95815707f700eb2eb5c3be13175c00b26e28c11b455a4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WebDecoy/cli/releases/download/v0.1.0/webdecoy_0.1.0_linux_arm64.tar.gz"
      sha256 "196f6d4af75dc21ba890a491726b8dd1c31e57f7f089a815283fed4a85d5010d"
    end
    on_intel do
      url "https://github.com/WebDecoy/cli/releases/download/v0.1.0/webdecoy_0.1.0_linux_amd64.tar.gz"
      sha256 "100f1e91a68734db84f886bac4829881190e73089da2b0f7678bd46a9283bd95"
    end
  end

  def install
    bin.install "webdecoy"
  end

  def caveats
    on_linux do
      "webdecoy stores its login with secret-tool: install libsecret-tools and run a Secret Service."
    end
  end

  test do
    assert_match "webdecoy #{version}", shell_output("#{bin}/webdecoy version")
  end
end

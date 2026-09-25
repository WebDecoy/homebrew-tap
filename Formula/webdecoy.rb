class Webdecoy < Formula
  desc "Sign in to WebDecoy and run its MCP server locally for AI assistants"
  homepage "https://github.com/WebDecoy/cli"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/WebDecoy/cli/releases/download/v0.1.1/webdecoy_0.1.1_darwin_arm64.tar.gz"
      sha256 "685a9f5b72a3e82e489bf59d8b684aa199c029bddf118123f20edd477ee24661"
    end
    on_intel do
      url "https://github.com/WebDecoy/cli/releases/download/v0.1.1/webdecoy_0.1.1_darwin_amd64.tar.gz"
      sha256 "f41bc259b13f6fd6735dd3f152ff90620356ef28ffa9cdedd979c2fcfc52be83"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WebDecoy/cli/releases/download/v0.1.1/webdecoy_0.1.1_linux_arm64.tar.gz"
      sha256 "ac1da067f197b68a64475ad0facf64005c2a237ec863bf92943ae9602fbf536c"
    end
    on_intel do
      url "https://github.com/WebDecoy/cli/releases/download/v0.1.1/webdecoy_0.1.1_linux_amd64.tar.gz"
      sha256 "e0e672da60e22612330f51ad844171d26ff05a9a1117d8dbe15e58bffb97574e"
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

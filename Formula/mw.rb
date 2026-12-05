# Written by the mwcli release workflow for each final release; do not edit by hand.
class Mw < Formula
  desc "MediaWiki CLI for editors: log in, read and edit pages on any wiki"
  homepage "https://github.com/mwcli/mwcli"
  version "0.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mwcli/mwcli/releases/download/v0.6.0/mw_0.6.0_darwin_arm64.tar.gz"
      sha256 "53f95dc5075f881191dc508c171337e04cd2a9604cc22c9e5154504f4e87e0c5"
    end
    on_intel do
      url "https://github.com/mwcli/mwcli/releases/download/v0.6.0/mw_0.6.0_darwin_amd64.tar.gz"
      sha256 "1f08601f1bc9db772235a85a20d3a48fa63b425feb9ff06b35c5f95f55bb4459"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mwcli/mwcli/releases/download/v0.6.0/mw_0.6.0_linux_arm64.tar.gz"
      sha256 "b4205b3aab0795ca101fd83b2a4df2d18287d17e68e53e82c818587c1984c920"
    end
    on_intel do
      url "https://github.com/mwcli/mwcli/releases/download/v0.6.0/mw_0.6.0_linux_amd64.tar.gz"
      sha256 "cfbe7d1ffa9e3f06f79ddfca2645e6fa575a734b9c31ee5190b96146d78541ae"
    end
  end

  def install
    bin.install "mw"
  end

  test do
    assert_match "mw version #{version}", shell_output("#{bin}/mw --version")
  end
end

# Written by the mwcli release workflow for each final release; do not edit by hand.
class Mw < Formula
  desc "MediaWiki CLI for editors: log in, read and edit pages on any wiki"
  homepage "https://github.com/mwcli/mwcli"
  version "0.9.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mwcli/mwcli/releases/download/v0.9.0/mw_0.9.0_darwin_arm64.tar.gz"
      sha256 "0020dc5993d8983d2bf3e5c3f04bdc7c46014f92461c51ae0c76c059e6c64f03"
    end
    on_intel do
      url "https://github.com/mwcli/mwcli/releases/download/v0.9.0/mw_0.9.0_darwin_amd64.tar.gz"
      sha256 "10c82e0c457519a0c1b96c4e82f4e7724f3afedef94cceeaab7ce900f800d874"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mwcli/mwcli/releases/download/v0.9.0/mw_0.9.0_linux_arm64.tar.gz"
      sha256 "075d60a367e5ba279945828d25017666e8f6fc5d7f2146a19566b6d45892ae8c"
    end
    on_intel do
      url "https://github.com/mwcli/mwcli/releases/download/v0.9.0/mw_0.9.0_linux_amd64.tar.gz"
      sha256 "42ef978da595745252a800149aa3495a2db8733cbf6c462f5bbc24bfaabd33dd"
    end
  end

  def install
    bin.install "mw"
  end

  test do
    assert_match "mw version #{version}", shell_output("#{bin}/mw --version")
  end
end

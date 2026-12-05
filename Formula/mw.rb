# Written by the mwcli release workflow for each final release; do not edit by hand.
class Mw < Formula
  desc "MediaWiki CLI for editors: log in, read and edit pages on any wiki"
  homepage "https://github.com/mwcli/mwcli"
  version "0.7.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mwcli/mwcli/releases/download/v0.7.0/mw_0.7.0_darwin_arm64.tar.gz"
      sha256 "7c94483d40e850fb089962c9e923db4b7a5a0bc7bf7ddedc76287921ea293e87"
    end
    on_intel do
      url "https://github.com/mwcli/mwcli/releases/download/v0.7.0/mw_0.7.0_darwin_amd64.tar.gz"
      sha256 "471e99713fa367f810d593bb20319aa5351cfdac045f8fa908649a25f3473668"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mwcli/mwcli/releases/download/v0.7.0/mw_0.7.0_linux_arm64.tar.gz"
      sha256 "9a02c99e800dcf6dc356e220c8e1fdb9e4ca8b3ea974909c289416d563108d9a"
    end
    on_intel do
      url "https://github.com/mwcli/mwcli/releases/download/v0.7.0/mw_0.7.0_linux_amd64.tar.gz"
      sha256 "d6e95f76468d928bbc877557cf6f83f08382cd46159316e6db7bf49227cd98c3"
    end
  end

  def install
    bin.install "mw"
  end

  test do
    assert_match "mw version #{version}", shell_output("#{bin}/mw --version")
  end
end

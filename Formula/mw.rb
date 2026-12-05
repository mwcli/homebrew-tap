# Written by the mwcli release workflow for each final release; do not edit by hand.
class Mw < Formula
  desc "MediaWiki CLI for editors: log in, read and edit pages on any wiki"
  homepage "https://github.com/mwcli/mwcli"
  version "0.6.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mwcli/mwcli/releases/download/v0.6.3/mw_0.6.3_darwin_arm64.tar.gz"
      sha256 "465c845f1178d8bcd981d8f9af7bc56d532f8d6ab093d7805ed41c8ff436d810"
    end
    on_intel do
      url "https://github.com/mwcli/mwcli/releases/download/v0.6.3/mw_0.6.3_darwin_amd64.tar.gz"
      sha256 "894ce43c63b01d78acbab3d109ee2bf6c8f28d540d6baff8c9adf32ca956d262"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mwcli/mwcli/releases/download/v0.6.3/mw_0.6.3_linux_arm64.tar.gz"
      sha256 "12b3f0b861e45796e96df19d333eb55214813258506f2c5c2cc92ac7d9f4f137"
    end
    on_intel do
      url "https://github.com/mwcli/mwcli/releases/download/v0.6.3/mw_0.6.3_linux_amd64.tar.gz"
      sha256 "696a61511c212c2cc59dee17c3cccccc1f85150f5b9e9a2baecc5143f950a790"
    end
  end

  def install
    bin.install "mw"
  end

  test do
    assert_match "mw version #{version}", shell_output("#{bin}/mw --version")
  end
end

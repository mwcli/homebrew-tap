# Written by the mwcli release workflow for each final release; do not edit by hand.
class Mw < Formula
  desc "MediaWiki CLI for editors: log in, read and edit pages on any wiki"
  homepage "https://github.com/mwcli/mwcli"
  version "0.6.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mwcli/mwcli/releases/download/v0.6.1/mw_0.6.1_darwin_arm64.tar.gz"
      sha256 "66c7fb5d8eb3180507ccd76b27959f33fcbf7d5f3d80aad1101ea86a002eeae4"
    end
    on_intel do
      url "https://github.com/mwcli/mwcli/releases/download/v0.6.1/mw_0.6.1_darwin_amd64.tar.gz"
      sha256 "7f9d46485c7a026dd33a30e7b5029d1e9658510818528de2f5c73e8220a14ab2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mwcli/mwcli/releases/download/v0.6.1/mw_0.6.1_linux_arm64.tar.gz"
      sha256 "469dc3acdd00eac5b96dd20f3b09ef124852810ace68afdda3b2bcb5685cc7da"
    end
    on_intel do
      url "https://github.com/mwcli/mwcli/releases/download/v0.6.1/mw_0.6.1_linux_amd64.tar.gz"
      sha256 "8caf0ea9a705e1c9e22d8857534191c9a742eb70fc59a9526175d0205f8ed427"
    end
  end

  def install
    bin.install "mw"
  end

  test do
    assert_match "mw version #{version}", shell_output("#{bin}/mw --version")
  end
end

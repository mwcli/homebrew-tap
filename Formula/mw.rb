# Written by the mwcli release workflow for each final release; do not edit by hand.
class Mw < Formula
  desc "MediaWiki CLI for editors: log in, read and edit pages on any wiki"
  homepage "https://github.com/mwcli/mwcli"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mwcli/mwcli/releases/download/v0.5.0/mw_0.5.0_darwin_arm64.tar.gz"
      sha256 "0e953c9e1e49fa7fae8e27860d9593a8d6b46d0d5e13861ef0fdc874ef69091e"
    end
    on_intel do
      url "https://github.com/mwcli/mwcli/releases/download/v0.5.0/mw_0.5.0_darwin_amd64.tar.gz"
      sha256 "456a46ee8a62c2aae5515479a2f0f1fffb5ce7061f2e9246ec2724786d2351a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mwcli/mwcli/releases/download/v0.5.0/mw_0.5.0_linux_arm64.tar.gz"
      sha256 "19567b6abfbdb89e81f67e8083a9f927975eaf2bf68d36bdc976094c5db555ab"
    end
    on_intel do
      url "https://github.com/mwcli/mwcli/releases/download/v0.5.0/mw_0.5.0_linux_amd64.tar.gz"
      sha256 "1fb7eebe22902b2b166ce586bad750e563f01961583b292a4a45d7132010e275"
    end
  end

  def install
    bin.install "mw"
  end

  test do
    assert_match "mw version #{version}", shell_output("#{bin}/mw --version")
  end
end

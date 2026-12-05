# Written by the mwcli release workflow for each final release; do not edit by hand.
class Mw < Formula
  desc "MediaWiki CLI for editors: log in, read and edit pages on any wiki"
  homepage "https://github.com/mwcli/mwcli"
  version "0.8.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mwcli/mwcli/releases/download/v0.8.0/mw_0.8.0_darwin_arm64.tar.gz"
      sha256 "df8c12047cc049783abccd638ad7075a0594f666ae68008f5bb0a373c0acdd59"
    end
    on_intel do
      url "https://github.com/mwcli/mwcli/releases/download/v0.8.0/mw_0.8.0_darwin_amd64.tar.gz"
      sha256 "0be93c8eb3eeccc3ba9170d28be332e568b6f546f3f8a5c635e7f3c1b9da0088"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mwcli/mwcli/releases/download/v0.8.0/mw_0.8.0_linux_arm64.tar.gz"
      sha256 "c52a1fee71a32690e0dbd5e0a9502c41974e7c3bde223dcb2e68cfcd6794f3b3"
    end
    on_intel do
      url "https://github.com/mwcli/mwcli/releases/download/v0.8.0/mw_0.8.0_linux_amd64.tar.gz"
      sha256 "ee5f78e1ecc89893eb927efabbd47abed16cf6fcd42d84b29c37be643ad9ffcf"
    end
  end

  def install
    bin.install "mw"
  end

  test do
    assert_match "mw version #{version}", shell_output("#{bin}/mw --version")
  end
end

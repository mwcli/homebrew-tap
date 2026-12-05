# Written by the mwcli release workflow for each final release; do not edit by hand.
class Mw < Formula
  desc "MediaWiki CLI for editors: log in, read and edit pages on any wiki"
  homepage "https://github.com/mwcli/mwcli"
  version "0.6.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mwcli/mwcli/releases/download/v0.6.2/mw_0.6.2_darwin_arm64.tar.gz"
      sha256 "3b9d2503e4d4087dd7f39663d359f59c5fc0bcf5e6c0cb9b9042eb462cfa43cb"
    end
    on_intel do
      url "https://github.com/mwcli/mwcli/releases/download/v0.6.2/mw_0.6.2_darwin_amd64.tar.gz"
      sha256 "1f4c28b89a34c48dbe67706fa33107022c050f45408e5af4cc3d225d9b2c53e0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mwcli/mwcli/releases/download/v0.6.2/mw_0.6.2_linux_arm64.tar.gz"
      sha256 "cfaa8841ca89028e3fd2b75181256e50755705ab547833fdf0b8c42c412b5120"
    end
    on_intel do
      url "https://github.com/mwcli/mwcli/releases/download/v0.6.2/mw_0.6.2_linux_amd64.tar.gz"
      sha256 "f34b2d6b68dccdf427b4502acb9b48a08f789fc12e8cff87d0fe0b37219ef31a"
    end
  end

  def install
    bin.install "mw"
  end

  test do
    assert_match "mw version #{version}", shell_output("#{bin}/mw --version")
  end
end

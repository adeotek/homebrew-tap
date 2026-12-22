# This file is generated — edit scripts/release/render-homebrew-formula.py in
# https://github.com/adeotek/moca and re-run it, do not hand-edit the tap.
class Moca < Formula
  desc "Coding agent for the terminal in one static Go binary"
  homepage "https://github.com/adeotek/moca"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/adeotek/moca/releases/download/v0.9.6/moca-v0.9.6-darwin-arm64.tar.gz"
      sha256 "2db617195a89094522bbe3750f4d5a3ca3e7f898cd27d79719eac48d7b272d35"
    end

    on_intel do
      url "https://github.com/adeotek/moca/releases/download/v0.9.6/moca-v0.9.6-darwin-amd64.tar.gz"
      sha256 "08b6382b6181f3552167837b233f3f57d2f24068ae47da630cdd6a34f22445c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adeotek/moca/releases/download/v0.9.6/moca-v0.9.6-linux-arm64.tar.gz"
      sha256 "619491c3885efa8cd915c6733eb40080d676d98ae8989d75ef42dbc27e71934c"
    end

    on_intel do
      url "https://github.com/adeotek/moca/releases/download/v0.9.6/moca-v0.9.6-linux-amd64.tar.gz"
      sha256 "116cbcc2124d75e4069e05474a1f5d0b880f2bc4cfbecd3188b5698af530fe18"
    end
  end

  def install
    bin.install "moca"
  end

  test do
    assert_match "moca v#{version}", shell_output("#{bin}/moca --version")
  end
end

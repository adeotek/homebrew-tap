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
      url "https://github.com/adeotek/moca/releases/download/v0.9.7/moca-v0.9.7-darwin-arm64.tar.gz"
      sha256 "2892469bb40df14efde8b4c0526ecf4c0e0663b3a869fc0fdb365c4a1f2cc9eb"
    end

    on_intel do
      url "https://github.com/adeotek/moca/releases/download/v0.9.7/moca-v0.9.7-darwin-amd64.tar.gz"
      sha256 "57d94366130f555779618c9b3f952a610ec9d33a4aa9b077c7e2b38944dc9d9a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adeotek/moca/releases/download/v0.9.7/moca-v0.9.7-linux-arm64.tar.gz"
      sha256 "d4a6a2cb41d51931986a9946b715aaa35477ee2a60afe5ae3978a509c2f9d8b4"
    end

    on_intel do
      url "https://github.com/adeotek/moca/releases/download/v0.9.7/moca-v0.9.7-linux-amd64.tar.gz"
      sha256 "13561243e6d030a0b94c9091a544c3db225ed2171eafe68ceccf3154bba68b15"
    end
  end

  def install
    bin.install "moca"
  end

  test do
    assert_match "moca v#{version}", shell_output("#{bin}/moca --version")
  end
end

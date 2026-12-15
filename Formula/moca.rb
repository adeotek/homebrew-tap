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
      url "https://github.com/adeotek/moca/releases/download/v0.9.2/moca-v0.9.2-darwin-arm64.tar.gz"
      sha256 "20d04b01cb671794f46cf39fa46165b95164216f0eb4913ecf3e4a7be4b48c95"
    end

    on_intel do
      url "https://github.com/adeotek/moca/releases/download/v0.9.2/moca-v0.9.2-darwin-amd64.tar.gz"
      sha256 "bdbcd31336d9cda5d713c218c207bb2136ba938257bb22f58b448dc9bbef6399"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adeotek/moca/releases/download/v0.9.2/moca-v0.9.2-linux-arm64.tar.gz"
      sha256 "fb232eb5fb9834b4eae98956d23cf1dbe976fa3afb384c74175df37ce9a33d60"
    end

    on_intel do
      url "https://github.com/adeotek/moca/releases/download/v0.9.2/moca-v0.9.2-linux-amd64.tar.gz"
      sha256 "5f159b137ff071ea504f46c04e28b63188f521d10ba6a9910bc20eb910ee23b0"
    end
  end

  def install
    bin.install "moca"
  end

  test do
    assert_match "moca v#{version}", shell_output("#{bin}/moca --version")
  end
end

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
      url "https://github.com/adeotek/moca/releases/download/v0.9.5/moca-v0.9.5-darwin-arm64.tar.gz"
      sha256 "0948b373b26206db42e64ccf3bf3214b2dcc194590affb1a0200b99cb0606c3f"
    end

    on_intel do
      url "https://github.com/adeotek/moca/releases/download/v0.9.5/moca-v0.9.5-darwin-amd64.tar.gz"
      sha256 "006138360d087f9b1dadbc3284ed6e48661a1cb18a2b64cca9817483037d6559"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adeotek/moca/releases/download/v0.9.5/moca-v0.9.5-linux-arm64.tar.gz"
      sha256 "96ff69295adfdfbafd90299bf832804707e232781b59b51410ae8853a8465eec"
    end

    on_intel do
      url "https://github.com/adeotek/moca/releases/download/v0.9.5/moca-v0.9.5-linux-amd64.tar.gz"
      sha256 "bb5e4d2ef29935437ce3ca8d1bae788a0609e67889b94c01b0f2a10ef54a5dd1"
    end
  end

  def install
    bin.install "moca"
  end

  test do
    assert_match "moca v#{version}", shell_output("#{bin}/moca --version")
  end
end

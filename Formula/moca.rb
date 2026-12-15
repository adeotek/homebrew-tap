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
      url "https://github.com/adeotek/moca/releases/download/v0.9.1/moca-v0.9.1-darwin-arm64.tar.gz"
      sha256 "650f755f45f5572fedfe9ec3dbb625f0f4293e5795c906de3841565e389207d1"
    end

    on_intel do
      url "https://github.com/adeotek/moca/releases/download/v0.9.1/moca-v0.9.1-darwin-amd64.tar.gz"
      sha256 "99b84e9107ffa44e7cf6b53b79b7bebdc45a8b1bcb16edbd148e2e1ee567c865"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adeotek/moca/releases/download/v0.9.1/moca-v0.9.1-linux-arm64.tar.gz"
      sha256 "0dce2909c7f6ecf414ccdec6ee8b9afdc72ef9897d8cdc600c5ee639176a13ed"
    end

    on_intel do
      url "https://github.com/adeotek/moca/releases/download/v0.9.1/moca-v0.9.1-linux-amd64.tar.gz"
      sha256 "39d1aeb6658d8a5e13be2c5189d6dba7e3cf6672766a44e59ba1dd06610631d1"
    end
  end

  def install
    bin.install "moca"
  end

  test do
    assert_match "moca v#{version}", shell_output("#{bin}/moca --version")
  end
end

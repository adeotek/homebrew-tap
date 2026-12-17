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
      url "https://github.com/adeotek/moca/releases/download/v0.9.3/moca-v0.9.3-darwin-arm64.tar.gz"
      sha256 "0c7e6cef4004ea43949c8c8f50aaf5b35c7edc824bf4b5578e34ed173c982ccf"
    end

    on_intel do
      url "https://github.com/adeotek/moca/releases/download/v0.9.3/moca-v0.9.3-darwin-amd64.tar.gz"
      sha256 "caf2dc88a974576d6fe584b437a5f821d6272126d264db81c0d9a0c9c42f2e54"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adeotek/moca/releases/download/v0.9.3/moca-v0.9.3-linux-arm64.tar.gz"
      sha256 "eacc881b31d8dd45e9fccf7f2daa925bf8ab65397feb9966041a2e7564a52c50"
    end

    on_intel do
      url "https://github.com/adeotek/moca/releases/download/v0.9.3/moca-v0.9.3-linux-amd64.tar.gz"
      sha256 "c2d27dfd68d3f7d73e59ecce1d825be5dbf669064696ba8e2dbadbdf7a21a1a9"
    end
  end

  def install
    bin.install "moca"
  end

  test do
    assert_match "moca v#{version}", shell_output("#{bin}/moca --version")
  end
end

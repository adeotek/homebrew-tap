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
      url "https://github.com/adeotek/moca/releases/download/v0.9.4/moca-v0.9.4-darwin-arm64.tar.gz"
      sha256 "2da28e023164deddf5619df434ce2eab64a56efb16db26c321fb42245daa4562"
    end

    on_intel do
      url "https://github.com/adeotek/moca/releases/download/v0.9.4/moca-v0.9.4-darwin-amd64.tar.gz"
      sha256 "a000675eb51c29b16d3e95fee2dc886340a820ad26af75bd388ab6cc18dfb3a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adeotek/moca/releases/download/v0.9.4/moca-v0.9.4-linux-arm64.tar.gz"
      sha256 "a53879d67f16f820c2a7974756a3033f8cc14e04c9dd266b5e472cdec661a575"
    end

    on_intel do
      url "https://github.com/adeotek/moca/releases/download/v0.9.4/moca-v0.9.4-linux-amd64.tar.gz"
      sha256 "506b143a9c63ee4fa4a19a0c8cd091e97be6a956c9bcf67bbfbdc737dd74db55"
    end
  end

  def install
    bin.install "moca"
  end

  test do
    assert_match "moca v#{version}", shell_output("#{bin}/moca --version")
  end
end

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
      url "https://github.com/adeotek/moca/releases/download/v0.9.0/moca-v0.9.0-darwin-arm64.tar.gz"
      sha256 "a2ed92bba30f7a9e329fc417cbfcfd9b23fcac2884e589a2651e0bf711340a1b"
    end

    on_intel do
      url "https://github.com/adeotek/moca/releases/download/v0.9.0/moca-v0.9.0-darwin-amd64.tar.gz"
      sha256 "555603f8a4de3dc6891d39cec2419e4c299bda52420b449fcc60cbf1e2b110d1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adeotek/moca/releases/download/v0.9.0/moca-v0.9.0-linux-arm64.tar.gz"
      sha256 "97bb7cb76e2fe5775bada8f1baf03f7a33eb462c88cacd71469ec31a326f601a"
    end

    on_intel do
      url "https://github.com/adeotek/moca/releases/download/v0.9.0/moca-v0.9.0-linux-amd64.tar.gz"
      sha256 "2ddfe8a79a985828fa3edbc526a3bbb75253bb8756eeb991ad2032088bb3db69"
    end
  end

  def install
    bin.install "moca"
  end

  test do
    assert_match "moca v#{version}", shell_output("#{bin}/moca --version")
  end
end

class Remi < Formula
  desc "Remote monitor for Claude Code CLI sessions"
  homepage "https://github.com/yooz-labs/remi"
  version "0.9.15"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/yooz-labs/remi/releases/download/v0.9.15/remi-darwin-arm64.tar.gz"
    sha256 "e154511db0506caaf02d2e942a370d3eff9f7e1fd0af84f94353b0b9981c1ec2"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/yooz-labs/remi/releases/download/v0.9.15/remi-linux-arm64.tar.gz"
      sha256 "9201fd3e0c8457c13073651745d9eb4b9950e343ee22742f02801abf70de0356"
    else
      url "https://github.com/yooz-labs/remi/releases/download/v0.9.15/remi-linux-x64.tar.gz"
      sha256 "45158cbcd1f1344344b6eeb68fe9def47b2af9a908572cd74b93cde1193c6627"
    end
  end

  def install
    bin.install "bin/remi"
    # License, notice and the bundled packages' notices (#1131).
    doc.install Dir["LICENSE", "NOTICE", "THIRD_PARTY_NOTICES"]
  end

  test do
    assert_match "remi #{version}", shell_output("#{bin}/remi --version")
  end
end


class Remi < Formula
  desc "Remote monitor for Claude Code CLI sessions"
  homepage "https://github.com/yooz-labs/remi"
  version "0.9.17"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/yooz-labs/remi/releases/download/v0.9.17/remi-darwin-arm64.tar.gz"
    sha256 "15d693aa0be44ba223cf4cd3be486288e778389db04e74ddc1bc2bbb534c75e2"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/yooz-labs/remi/releases/download/v0.9.17/remi-linux-arm64.tar.gz"
      sha256 "de6e0ce03be8147742277686b6423d25ce5d8aa4b2188c888d88d2085f2f92a2"
    else
      url "https://github.com/yooz-labs/remi/releases/download/v0.9.17/remi-linux-x64.tar.gz"
      sha256 "bba8e95d2bf34dd9db03754b93b9b09fec50d3bb72ca2562826e27cac591a553"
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


class Remi < Formula
  desc "Remote monitor for Claude Code CLI sessions"
  homepage "https://github.com/yooz-labs/remi"
  version "0.9.14"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/yooz-labs/remi/releases/download/v0.9.14/remi-darwin-arm64.tar.gz"
    sha256 "b43dd09cb4f4e5d8346ce010dfb8d5890672dc331302fea22108845bbc209618"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/yooz-labs/remi/releases/download/v0.9.14/remi-linux-arm64.tar.gz"
      sha256 "9834cdd0e33a9b5d8c799bf6ab191bf7aa98277a655b247fb70487d4a17c76d0"
    else
      url "https://github.com/yooz-labs/remi/releases/download/v0.9.14/remi-linux-x64.tar.gz"
      sha256 "d54d1f34378d27addf439f4cacdda1bc46d7f6c5acd62ba2855d2c5432ec0286"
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


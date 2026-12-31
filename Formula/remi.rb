class Remi < Formula
  desc "Remote monitor for Claude Code CLI sessions"
  homepage "https://github.com/yooz-labs/remi"
  version "0.9.16"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/yooz-labs/remi/releases/download/v0.9.16/remi-darwin-arm64.tar.gz"
    sha256 "1902c4378c022be4ce43c685233a9da4080e808940e52e021ee86db043096ccc"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/yooz-labs/remi/releases/download/v0.9.16/remi-linux-arm64.tar.gz"
      sha256 "f33f104b8a615d57f7ef4ed020e5d359461a54c253eb9ae7245874ac5abec2fb"
    else
      url "https://github.com/yooz-labs/remi/releases/download/v0.9.16/remi-linux-x64.tar.gz"
      sha256 "f01034d44a220896df24ba50372f4117498ec4fdff09c19b306c4bfdaa27a5ed"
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


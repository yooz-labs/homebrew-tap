class Remi < Formula
  desc "Remote monitor for Claude Code CLI sessions"
  homepage "https://github.com/yooz-labs/remi"
  version "0.9.3"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://registry.npmjs.org/@yooz-labs/remi-darwin-arm64/-/remi-darwin-arm64-0.9.3.tgz"
    sha256 "1c59a79ab16a1ec3b40141a418897bbc2b6a8c6d16af86b2ea7aca58bfafda85"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://registry.npmjs.org/@yooz-labs/remi-linux-arm64/-/remi-linux-arm64-0.9.3.tgz"
      sha256 "5704fec4f4454567daac888c2a461b2e9efa8348e5484004fa3282332fe6794e"
    else
      url "https://registry.npmjs.org/@yooz-labs/remi-linux-x64/-/remi-linux-x64-0.9.3.tgz"
      sha256 "2948e1bb204045f59bbcc8464ea1047bce6366f177b10c2b87434448339ed03b"
    end
  end

  def install
    bin.install "bin/remi"
    # License, notice and the bundled packages' notices (#1131); a tarball from
    # before #1131 has no THIRD_PARTY_NOTICES, so only what exists is installed.
    doc.install Dir["LICENSE", "NOTICE", "THIRD_PARTY_NOTICES"]
  end

  test do
    assert_match "remi #{version}", shell_output("#{bin}/remi --version")
  end
end


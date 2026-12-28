cask "transit" do
  version "1.1,1866"
  sha256 "ab4bc5c15bd6fa5c117b6c7d8b5a47a4d8a4ba4cc7f1f9b339ce0ca02f22b99d"

  url "https://downloads.yooz.live/live.yooz.transit/Transit-#{version.csv.first}-build#{version.csv.second}-direct.dmg"
  name "Transit"
  desc "GPU-accelerated Ubuntu desktop virtual machines on Apple silicon Macs"
  homepage "https://yooz.live/transit"

  livecheck do
    url "https://downloads.yooz.live/live.yooz.transit/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "TransitApp.app"

  # Intentionally excludes ~/Library/Containers/live.yooz.transit,
  # ~/Library/Application Support/live.yooz.transit, and ~/Library/Group Containers
  # so virtual machines and disk images are never deleted.
  zap trash: [
    "~/Library/Caches/live.yooz.transit",
    "~/Library/Preferences/live.yooz.transit.plist",
  ]
end

cask "glidedock" do
  version "6.20.1"
  sha256 "d1d2239c97a0f55cbb1ca333230eaf5ffe676eb1f83d47e3af443129f4e0958b"

  url "https://glidedock.app/updates/GlideDock-#{version}.zip"
  name "GlideDock"
  desc "Windows 11 style window snapping, Alt+Tab and Dock previews"
  homepage "https://glidedock.app/"

  livecheck do
    url "https://glidedock.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "GlideDock.app"

  uninstall quit: "app.glidedock.GlideDock"

  zap trash: [
    "~/Library/Caches/app.glidedock.GlideDock",
    "~/Library/HTTPStorages/app.glidedock.GlideDock",
    "~/Library/Logs/GlideDock",
    "~/Library/Preferences/app.glidedock.GlideDock.plist",
  ]
end

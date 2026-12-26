cask "glidedock" do
  version "6.19.0"
  sha256 "7530564df6746b758d30d8f8da007218cff6d3e865ff7f9e759316825177a4f5"

  url "https://glidedock.app/updates/GlideDock-#{version}.zip"
  name "GlideDock"
  desc "Windows 11 style window snapping, Alt+Tab and Dock previews"
  homepage "https://glidedock.app/"

  livecheck do
    url "https://glidedock.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "GlideDock.app"

  uninstall quit: "app.glidedock.GlideDock"

  zap trash: [
    "~/Library/Caches/app.glidedock.GlideDock",
    "~/Library/HTTPStorages/app.glidedock.GlideDock",
    "~/Library/Logs/GlideDock",
    "~/Library/Preferences/app.glidedock.GlideDock.plist",
  ]

  caveats <<~EOS
    GlideDock is not notarized by Apple. On first launch macOS asks you to allow it once:
      System Settings › Privacy & Security › Open Anyway
    Updates install from inside the app (GlideDock › Settings › About).
  EOS
end

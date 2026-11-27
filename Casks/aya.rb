cask "aya" do
  version "0.21.1"
  sha256 "53b22ac644e16a4d815b827a4f2c42f9fd41b81ab0f4ffd51c74a9f2cedd36bb"

  url "https://github.com/aya-hq/aya/releases/download/v#{version}/Aya-#{version}-arm64.dmg"
  name "Aya"
  desc "Terminal workspace for coding agents"
  homepage "https://aya.codes/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Aya updates itself from its GitHub releases.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Aya.app"
  binary "#{appdir}/Aya.app/Contents/Resources/app.asar.unpacked/bin/aya"

  zap trash: [
    "~/.aya",
    "~/Library/Application Support/Aya",
    "~/Library/Caches/aya-updater",
    "~/Library/Caches/com.aya.app",
    "~/Library/Caches/com.aya.app.ShipIt",
    "~/Library/HTTPStorages/com.aya.app",
    "~/Library/Preferences/com.aya.app.plist",
  ]
end

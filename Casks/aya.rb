cask "aya" do
  version "0.21.1"
  sha256 arm:          "53b22ac644e16a4d815b827a4f2c42f9fd41b81ab0f4ffd51c74a9f2cedd36bb",
         x86_64_linux: "79766c14452b21e417919cd8c31326ba568ade21f3e97038a63db564ed84b28f"

  on_macos do
    url "https://github.com/aya-hq/aya/releases/download/v#{version}/Aya-#{version}-arm64.dmg"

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
  on_linux do
    url "https://github.com/aya-hq/aya/releases/download/v#{version}/Aya-#{version}.AppImage"

    depends_on arch: :x86_64

    # Installs the AppImage's desktop entry and icon too. The name carries no version, so Aya's own update
    # replaces the same file.
    app_image "Aya-#{version}.AppImage", target: "Aya.AppImage"

    zap trash: [
      "~/.aya",
      "~/.cache/aya-updater",
      "~/.config/Aya",
    ]
  end

  name "Aya"
  desc "Terminal workspace for coding agents"
  homepage "https://aya.codes/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Aya updates itself from its GitHub releases.
  auto_updates true
end

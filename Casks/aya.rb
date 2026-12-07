cask "aya" do
  version "0.23.3"
  sha256 arm:          "016f3d16b38099defe7c74bc70fa236cdf44677ac515a66327927d83ee038cb1",
         x86_64_linux: "db6271f52ffc849be74c052dd258862ce6e46ab5a50d37cc32177bca8c77ba8a"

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
    generated_script "aya", content: <<~SH
      #!/bin/sh
      set -eu
      appimage="${AYA_APPIMAGE:-$HOME/Applications/Aya.AppImage}"
      if [ ! -x "$appimage" ]; then
        echo "aya: $appimage not found; reinstall it with: brew reinstall aya-hq/tap/aya" >&2
        exit 1
      fi
      cache="${XDG_CACHE_HOME:-$HOME/.cache}/aya-cli"
      key=$(stat -c '%Y-%s' "$appimage")
      cli="$cache/$key/squashfs-root/resources/app.asar.unpacked/bin/aya"
      if [ ! -x "$cli" ]; then
        mkdir -p "$cache"
        tmp=$(mktemp -d "$cache/.extract-XXXXXX")
        (cd "$tmp" && "$appimage" --appimage-extract 'resources/app.asar.unpacked/*' >/dev/null)
        mv -T "$tmp" "$cache/$key" 2>/dev/null || rm -rf "$tmp"
        find "$cache" -mindepth 1 -maxdepth 1 ! -name "$key" ! -name ".extract-*" -exec rm -rf {} +
      fi
      exec "$cli" "$@"
    SH
    generated_script "aya-app", content: <<~SH
      #!/bin/sh
      exec "${AYA_APPIMAGE:-$HOME/Applications/Aya.AppImage}" "$@"
    SH
    binary "aya"
    binary "aya-app"

    zap trash: [
      "~/.aya",
      "~/.cache/aya-cli",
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

cask "live-wallpaper" do
  version "20261211-2026"
  sha256 "34dfab0eab03fd373dd80b21c0c9059af24cc3f783f5d6049a8f3c8255ee8ccc"

  url "https://github.com/GilberSouza/homebrew-tap/releases/download/v#{version}/LiveWallpaper-#{version}.dmg"
  name "LiveWallpaper"
  desc "Toca um vídeo como wallpaper da área de trabalho (app de barra de menus)"
  homepage "https://github.com/GilberSouza/homebrew-tap"

  depends_on macos: ">= :golden_gate"

  app "LiveWallpaper.app"

  # App sem notarização (assinatura ad hoc): tira a quarentena para abrir sem bloqueio do Gatekeeper.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/LiveWallpaper.app"]
  end

  zap trash: [
    "~/Library/Application Support/LiveWallpaper",
    "~/Library/Preferences/com.gilber.LiveWallpaper.plist",
  ]
end

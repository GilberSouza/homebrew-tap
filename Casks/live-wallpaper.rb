cask "live-wallpaper" do
  version "20261211-2043"
  sha256 "6fb8c24912ba2adc511149de9f403fbb8f11b56e987e0dc44aa4d851c0d12c54"

  url "https://github.com/GilberSouza/homebrew-tap/releases/download/v#{version}/LiveWallpaper-#{version}.dmg"
  name "LiveWallpaper"
  desc "Toca um vídeo como wallpaper da área de trabalho (app de barra de menus)"
  homepage "https://github.com/GilberSouza/homebrew-tap"

  depends_on macos: :golden_gate

  app "LiveWallpaper.app"

  # App sem notarização (assinatura ad hoc): tira a quarentena para abrir sem bloqueio do Gatekeeper.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/LiveWallpaper.app"]
  end

  zap trash: [
    "~/Library/Application Support/LiveWallpaper",
    "~/Library/Preferences/com.gilber.LiveWallpaper.plist",
  ]
end

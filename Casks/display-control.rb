cask "display-control" do
  version "1.0.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/teddychan/display-control-macos/releases/download/v#{version}/DisplayControl-v#{version}.zip"
  name "Display Control"
  desc "Darken an external display while you are away and light it on local input"
  homepage "https://github.com/teddychan/display-control-macos"

  auto_updates true
  depends_on macos: :tahoe

  app "Display Control.app"

  uninstall quit: "com.dragonapp.display-control"

  zap trash: [
    "~/Library/Caches/com.dragonapp.display-control",
    "~/Library/HTTPStorages/com.dragonapp.display-control",
    "~/Library/Logs/com.dragonapp.display-control",
    "~/Library/Preferences/com.dragonapp.display-control.plist",
    "~/Library/Preferences/com.dragonapp.display-control.settings.plist",
    "~/Library/Saved Application State/com.dragonapp.display-control.savedState",
  ]
end

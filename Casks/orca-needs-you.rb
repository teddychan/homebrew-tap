cask "orca-needs-you" do
  version "1.0.1"
  sha256 "fd7b915820ce6bf8a0ebde0b9fda6bae69093dde15839eee2120ed517fe92a33"

  url "https://github.com/teddychan/orca-needs-you-macos/releases/download/v#{version}/OrcaNeedsYou-v#{version}.zip"
  name "Orca Needs You"
  desc "Menu bar bell for Orca items waiting on you"
  homepage "https://github.com/teddychan/orca-needs-you-macos"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Orca Needs You.app"

  uninstall quit: "com.dragonapp.orca-needs-you"

  zap trash: [
    "~/Library/Caches/com.dragonapp.orca-needs-you",
    "~/Library/HTTPStorages/com.dragonapp.orca-needs-you",
    "~/Library/Preferences/com.dragonapp.orca-needs-you.plist",
    "~/Library/Preferences/com.dragonapp.orca-needs-you.settings.plist",
    "~/Library/Saved Application State/com.dragonapp.orca-needs-you.savedState",
  ]
end

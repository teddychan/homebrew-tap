cask "orca-needs-you" do
  version "1.0.0"
  sha256 "ce57d30c7af8a6558d74e3dd83b5d8ac7228d47eba1eea6325ab0fec29badf03"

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

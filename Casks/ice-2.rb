cask "ice-2" do
  # macOS 27.0 to 27.3 stays on 3.3.2, because depends_on can't name 27.3.1. The release workflow
  # rewrites only the lines that start with exactly two spaces, so keep this indentation.
  if MacOS.full_version < "27.3.1"
    version "3.3.2"
    sha256 "b400d0057bba72bc9cac0ab1a6a868070caccde966ddde7ca610ed5742457db9"
  else
  version "3.4.0"
  sha256 "cb005e82d4c83970845a55a2539f173400e530ef2851fc1046e230ad4c6d7ec7"
  end

  url "https://github.com/teddychan/ice-2-macos/releases/download/v#{version}/Ice-2-v#{version}.zip"
  name "Ice 2"
  desc "Menu bar manager"
  homepage "https://github.com/teddychan/ice-2-macos"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Ice 2.app"

  uninstall quit: "com.dragonapp.ice"

  zap trash: [
    "~/Library/Application Support/com.dragonapp.ice",
    "~/Library/Caches/com.dragonapp.ice",
    "~/Library/HTTPStorages/com.dragonapp.ice",
    "~/Library/Preferences/com.dragonapp.ice.plist",
    "~/Library/Saved Application State/com.dragonapp.ice.savedState",
  ]
end

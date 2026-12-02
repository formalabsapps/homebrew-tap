cask "fswitcher" do
  version "1.1.3"
  sha256 "d4bdccbb71f5a1944ffcbf34087c8d4d8f416b74e783a5ba3f6e3fe0b51cc12c"

  url "https://fswitcher.app/releases/fswitcher-#{version}.dmg"
  name "FSwitcher"
  desc "Command-Tab replacement for multiple displays, Spaces and full-screen apps"
  homepage "https://fswitcher.app/"

  livecheck do
    url "https://fswitcher.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :tahoe

  app "FSwitcher.app"

  uninstall quit: "app.fernando.fswitcher"

  zap trash: [
    "~/Library/Caches/app.fernando.fswitcher",
    "~/Library/HTTPStorages/app.fernando.fswitcher",
    "~/Library/Logs/FSwitcher",
    "~/Library/Logs/FSwitcher.log",
    "~/Library/Preferences/app.fernando.fswitcher.plist",
  ]
end

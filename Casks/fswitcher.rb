cask "fswitcher" do
  version "1.1.2"
  sha256 "84406a2e91507c53e4de992982d9a0f85db213a980f0107950dbfea5e8616201"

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

cask "switchyard" do
  version "0.3.4"
  sha256 "7b89e1fdb94d4199ea58e435b77a3450e1b8b157be3bca25a00ae6fca39d904a"

  url "https://updates.horon.ro/switchyard/#{version}/Switchyard-#{version}.zip"
  name "Switchyard"
  desc "Browser picker that opens each link in the right browser and profile"
  homepage "https://horon.ro/apps/switchyard/"

  livecheck do
    url "https://updates.horon.ro/switchyard/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Switchyard.app"

  uninstall quit: "ro.horon.switchyard"

  zap trash: [
    "~/Library/Application Support/Switchyard",
    "~/Library/Caches/ro.horon.switchyard",
    "~/Library/HTTPStorages/ro.horon.switchyard",
    "~/Library/Preferences/ro.horon.switchyard.plist",
    "~/Library/WebKit/ro.horon.switchyard",
  ]
end

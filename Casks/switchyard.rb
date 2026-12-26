cask "switchyard" do
  version "0.3.5"
  sha256 "f2c285cfdcce37e0b492b984bc34a61c52f6d9cbed677c203a81c0f83a7dcc89"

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

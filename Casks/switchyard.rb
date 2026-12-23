cask "switchyard" do
  version "0.3.3"
  sha256 "e54fa884f79201f2bd17b32fb36895689620f9db92db5b3944f90a42bc4d5053"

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

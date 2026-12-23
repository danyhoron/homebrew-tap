cask "socot" do
  version "0.2.5"
  sha256 "e9604c7e02fe733b0b4eae435fe92a1897d2b85ebdb19669f465cfd7aef275cb"

  url "https://updates.horon.ro/socot/#{version}/Socot-#{version}.dmg"
  name "Socot"
  desc "Natural-language calculator scratchpad"
  homepage "https://horon.ro/apps/socot/"

  livecheck do
    url "https://updates.horon.ro/socot/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Socot.app"

  uninstall quit: "ro.horon.socot"

  # Application Support holds the user's sheets, so zap moves them to the Trash too.
  zap trash: [
    "~/Library/Application Support/ro.horon.socot",
    "~/Library/Caches/ro.horon.socot",
    "~/Library/LaunchAgents/Socot.plist",
    "~/Library/Preferences/ro.horon.socot.plist",
    "~/Library/WebKit/ro.horon.socot",
  ]
end

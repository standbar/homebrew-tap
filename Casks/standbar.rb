cask "standbar" do
  version "1.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/alidoost/standbar/releases/download/v#{version}/Standbar.dmg"
  name "Standbar"
  desc "Menu bar app for Bluetooth standing desks with standing and walking goals"
  homepage "https://standbar.day"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Standbar.app"

  uninstall quit: "day.standbar.app"

  zap trash: [
    "~/Library/Preferences/day.standbar.app.plist",
    "~/Library/Preferences/com.standbar.app.plist",
    "~/Library/Preferences/com.desk-control.app.plist",
    "~/Library/Preferences/com.alidoost.deskcontrol.plist",
    "~/Library/Preferences/local.deskcontrol.DeskControl.plist",
  ]
end

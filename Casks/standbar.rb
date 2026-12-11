cask "standbar" do
  version "1.2.2"
  sha256 "0d5c681f34613d93ec4ad91b7dbc41d27106e7f5f71fac1b4353eede04a8d1cf"

  url "https://github.com/standbar/standbar/releases/download/v#{version}/Standbar.dmg"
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

cask "standbar" do
  version "1.2"
  sha256 "234e25b54569fa97fd7e39ed9921b5a2a83a1251be8f3a8989c7d857511e45ee"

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

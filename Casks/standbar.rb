cask "standbar" do
  version "1.1"
  sha256 "d0a701f7ed9b4b0651e208f1860110c3f1ac77475a8039a9f0158a5cb2ef624b"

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

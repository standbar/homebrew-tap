cask "desk-control" do
  version "1.0"
  sha256 "187e0f29971b4c43bf9105fe88ceb4f8f38aab3aa2fae737fcd1d3220ab4c6e1"

  url "https://github.com/alidoost/desk-control/releases/download/v#{version}/DeskControl.dmg"
  name "Desk Control"
  desc "Menu bar app for Bluetooth standing desks with standing and walking goals"
  homepage "https://github.com/alidoost/desk-control"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Desk Control.app"

  uninstall quit: "com.desk-control.app"

  zap trash: [
    "~/Library/Preferences/com.desk-control.app.plist",
    "~/Library/Preferences/com.alidoost.deskcontrol.plist",
    "~/Library/Preferences/local.deskcontrol.DeskControl.plist",
  ]
end

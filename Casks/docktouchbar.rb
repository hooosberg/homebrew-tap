cask "docktouchbar" do
  version "1.32"
  sha256 "05b090e9b71d33a9bb4bff52350acf94da3d36754815b9f2c28bfbfc230d5b80"

  url "https://github.com/hooosberg/DockTouchBar/releases/download/v#{version}/DockTouchBar-#{version}.dmg"
  name "DockTouchBar"
  desc "Dock on the Touch Bar with live AI coding agent status"
  homepage "https://hooosberg.com/en/apps/docktouchbar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "DockTouchBar.app"

  zap trash: [
    "~/Library/Application Support/DockTouchBar",
    "~/Library/Preferences/com.maohuhu.docktouchbar.plist",
  ]
end

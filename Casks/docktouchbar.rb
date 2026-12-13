cask "docktouchbar" do
  version "1.33"
  sha256 "ffc15b7dd5db45f606a45e5d09ee0e0abfc3cceef78b0e75d56db08b5b6b1f26"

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

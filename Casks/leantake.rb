cask "leantake" do
  version "2.3.8"
  sha256 "7dda329a80c662f1c6611d707f8152c4b1001eb52806bcfc0076dc242ab89176"

  url "https://leantake.hooosberg.com/downloads/leantake/LeanTake.dmg"
  name "LeanTake"
  desc "Lightweight native screen recorder with virtual camera and auto-zoom"
  homepage "https://leantake.hooosberg.com/"

  livecheck do
    url "https://leantake.hooosberg.com/downloads/leantake/version.json"
    strategy :json do |json|
      json["latest_version"]
    end
  end

  depends_on macos: :sequoia

  app "LeanTake.app"

  zap trash: [
    "~/Library/Application Support/LeanTake",
    "~/Library/Caches/com.leantake.app.direct",
    "~/Library/Preferences/com.leantake.app.direct.plist",
  ]
end

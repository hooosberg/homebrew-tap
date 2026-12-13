cask "needlevox" do
  version "0.5.3"
  sha256 "f6ce90d1799e9f17bc05bbf977e3f115e2fa9d92ef14090b7ab3ae27d840f78a"

  url "https://needlevox.hooosberg.com/downloads/needlevox/NeedleVox.dmg"
  name "NeedleVox"
  desc "Offline voice dictation powered by Apple Neural Speech"
  homepage "https://needlevox.hooosberg.com/"

  livecheck do
    url "https://needlevox.hooosberg.com/downloads/needlevox/version.json"
    strategy :json do |json|
      json["latest_version"]
    end
  end

  depends_on macos: :tahoe

  app "NeedleVox.app"

  zap trash: [
    "~/Library/Application Support/NeedleVox",
    "~/Library/Caches/com.hooosberg.needlevox",
    "~/Library/Preferences/com.hooosberg.needlevox.plist",
  ]
end

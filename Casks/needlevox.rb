cask "needlevox" do
  version "0.5.2"
  sha256 "5fbee261d729d488435d6917c48ce2dea636bf943ca26449221f9b8bd7bc8d12"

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

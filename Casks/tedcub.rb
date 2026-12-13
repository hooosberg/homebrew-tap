cask "tedcub" do
  version "0.1.25"
  sha256 "c439210f26f37aa0311f97b5ff79b2a3437a5a28e0cf917e94cfce8acec4e707"

  url "https://github.com/hooosberg/tedcub/releases/download/v#{version}/Tedcub-macOS.dmg"
  name "Tedcub"
  desc "Local-first multi-agent desktop chat OS built on SOP.md"
  homepage "https://tedcub.hooosberg.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Tedcub.app"

  zap trash: [
    "~/Library/Application Support/Tedcub",
    "~/Library/Preferences/com.hooosberg.tedcub.plist",
  ]
end

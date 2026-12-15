cask "tedcub" do
  version "0.1.32"
  sha256 "6014b7f44aee7e06d438788f4779cf5b3a3d6fb5b2b2a7f26bb467a9b288556b"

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

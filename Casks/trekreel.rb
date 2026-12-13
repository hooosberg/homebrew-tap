cask "trekreel" do
  arch arm: "arm64", intel: "x64"

  version "2.2.2"
  sha256 arm:   "b76e3e506c243617f203078c0e03b63f8567ab44a6b00d1c272dc6c40c345348",
         intel: "5bc137745182ce137a636b13bd0a2037259ca7004f032c4b8b74ba5d3c7ed397"

  url "https://github.com/hooosberg/TrekReel/releases/download/v#{version}/TrekReel-#{version}-#{arch}.dmg"
  name "TrekReel"
  desc "Local-first 3D printable map, art poster, and 4K route video studio"
  homepage "https://trekreel.hooosberg.com/"

  livecheck do
    url "https://trekreel.hooosberg.com/downloads/trekreel/version.json"
    strategy :json do |json|
      json["latest_version"]
    end
  end

  depends_on macos: :monterey

  app "TrekReel.app"

  zap trash: [
    "~/Library/Application Support/TrekReel",
    "~/Library/Caches/com.trekreel.app",
    "~/Library/Preferences/com.trekreel.app.plist",
  ]
end

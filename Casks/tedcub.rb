cask "tedcub" do
  version "0.1.35"
  sha256 "ad3eda1a45e85cb37259ee13206e46cb69e76073be194aa0960b50d2e3c3e59c"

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

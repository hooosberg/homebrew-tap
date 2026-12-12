cask "tedcub" do
  version "0.1.21"
  sha256 "d8bdc84f79dbc8da5f41327c18bf41f0e6566c61cb0b6756e48bc18d9be2625c"

  url "https://github.com/hooosberg/tedcub/releases/download/v#{version}/Tedcub-macOS.dmg",
      verified: "github.com/hooosberg/tedcub/"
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

cask "tedcub" do
  version "0.1.40"
  sha256 "8d296aeae892631bdf080153d95a6b43375bc9a07884e42bab2cef0ada110bda"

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

cask "stockbar" do
  version "1.4.2"
  sha256 "d3e6d2fc388633766d4ade31ffea57ad6464654862d9bd4fabb0c9205d3ce2c7"

  url "https://github.com/VGEAREN/Stockbar/releases/download/v#{version}/Stockbar-v#{version}.dmg"
  name "Stockbar"
  desc "Menu bar stock tracker for A-share, Hong Kong, and US markets"
  homepage "https://github.com/VGEAREN/Stockbar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Stockbar.app"

  zap trash: [
    "~/Library/Application Support/Stockbar",
    "~/Library/Preferences/com.vgearen.Stockbar.plist",
  ]
end

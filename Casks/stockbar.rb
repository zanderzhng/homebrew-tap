cask "stockbar" do
  version "1.4.4"
  sha256 "6fdd58910633f412d282aee442efa3f6978fcbcf82b9981572efe6103ac8de16"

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

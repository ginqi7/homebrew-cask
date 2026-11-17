cask "qview" do
  version "7.1"
  sha256 "fa34d0e54601b8557f4e879527b9bb1e728ace5c7c1c69cf126700ca4d0b5817"

  url "https://github.com/jurplel/qView/releases/download/#{version}/qView-#{version}.dmg"
  name "qView"
  desc "Practical and minimal image viewer"
  homepage "https://interversehq.com/qview/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "qView.app"

  zap trash: [
    "~/Library/Preferences/com.interversehq.qView.plist",
    "~/Library/Saved Application State/com.interversehq.qView.savedState",
  ]
end

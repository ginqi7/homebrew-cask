cask "hopiris" do
  version "0.2.0"
  sha256 "0b40b34e47e5d466d7699f240d54d91dcae0f3d0c2866b21df93b9226d0285b0"

  url "https://github.com/LuciusChen/hopiris/releases/download/v#{version}/Hopiris-#{version}-macOS-arm64.dmg"
  name "Hopiris"
  desc "Menu bar companion for sing-box"
  homepage "https://github.com/LuciusChen/hopiris"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Hopiris.app"

  uninstall quit: "org.singboxmenu.monitor"

  zap trash: [
    "~/Library/Preferences/org.singboxmenu.monitor.plist",
    "~/Library/Saved Application State/org.singboxmenu.monitor.savedState",
  ]
end

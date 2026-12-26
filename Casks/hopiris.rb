cask "hopiris" do
  version "0.2.3"
  sha256 "b5e7cdd31d74cc4ef91faca0c9f731ed1f2cfe4f6ee0c0ce2df611bc9b9c0b61"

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

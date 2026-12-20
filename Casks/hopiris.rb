cask "hopiris" do
  version "0.2.1"
  sha256 "2461d17d743fc053f8f0225e183110c93d08307155dfc7b3fea74a7563f35d05"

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

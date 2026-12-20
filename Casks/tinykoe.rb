cask "tinykoe" do
  version "0.1.7"
  sha256 "80f9f045de911eb3ec9c479877c946cf45957f02476ad0c6b2cf08a0288a03de"

  url "https://github.com/missuo/tinykoe/releases/download/v#{version}/TinyKoe-#{version}-arm64.dmg"
  name "TinyKoe"
  desc "Minimal press-to-talk dictation for macOS"
  homepage "https://github.com/missuo/tinykoe"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "tinykoe.app"

  uninstall quit: "sb.moe.tinykoe"

  zap trash: [
    "~/Library/Application Support/tinykoe",
    "~/Library/Caches/sb.moe.tinykoe",
    "~/Library/HTTPStorages/sb.moe.tinykoe",
    "~/Library/Preferences/sb.moe.tinykoe.plist",
    "~/Library/Saved Application State/sb.moe.tinykoe.savedState",
  ]
end

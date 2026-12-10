cask "cutout" do
  version "2.3.2"
  sha256 "e8df05c3b4ee10a195b6564dcc58937905ef6dac4648d35c63d6a7adda742534"

  url "https://github.com/cutout-design/cutout/releases/download/v#{version}/Cutout-#{version}.dmg"
  name "Cutout"
  desc "Lightweight raster scratchpad for designers"
  homepage "https://cutout.design/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Cutout.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/app.cutout.sfl*",
    "~/Library/Application Support/Cutout",
    "~/Library/Caches/app.cutout",
    "~/Library/Caches/app.cutout.ShipIt",
    "~/Library/HTTPStorages/app.cutout",
    "~/Library/Logs/Cutout",
    "~/Library/Preferences/app.cutout.plist",
    "~/Library/Saved Application State/app.cutout.savedState",
  ]
end

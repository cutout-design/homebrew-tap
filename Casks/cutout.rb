cask "cutout" do
  version "2.2.0"
  sha256 "c092515b9765daa61c7a29a92e179da8d8cc87162c5bc29507c5862396888c77"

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

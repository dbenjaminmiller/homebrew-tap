cask "dewarper" do
  version "1.1.3"
  sha256 "2559c6440c3476835856effe75576450ef5acd31d9a1dce3d90a17649c8677d5"

  url "https://github.com/dbenjaminmiller/dewarper/releases/download/v#{version}/dewarper-#{version}-macos-universal.zip"
  name "Dewarper"
  desc "Automatic page dewarping software"
  homepage "https://github.com/dbenjaminmiller/dewarper"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Dewarper.app"

  zap trash: [
    "~/Library/Application Support/Dewarper",
    "~/Library/Caches/Dewarper",
    "~/Library/Caches/org.dbmiller.dewarper",
    "~/Library/HTTPStorages/org.dbmiller.dewarper",
    "~/Library/Preferences/Dewarper Preferences",
    "~/Library/Preferences/org.dbmiller.dewarper.plist",
  ]
end

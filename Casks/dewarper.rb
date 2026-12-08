cask "dewarper" do
  version "1.0.1"
  sha256 "832a1d59ca07afe922b422e58e19f21147672c5be9705a9100a00163baddf064"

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

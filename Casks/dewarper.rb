cask "dewarper" do
  version "1.1.1"
  sha256 "35e6ded1d4ef5ed823fda726542d0bba2da342a683c625aa0170e014f6e0a7d8"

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

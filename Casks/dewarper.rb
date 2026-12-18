cask "dewarper" do
  version "1.1.2"
  sha256 "2166cbe647d5ba8a3b19aa3729d4cda2e66ad37b151e811eebef64805e27e074"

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

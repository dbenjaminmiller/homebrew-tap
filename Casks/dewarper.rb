cask "dewarper" do
  version "1.0.0"
  sha256 "d69f3d67b4a6acc0fec167bba266fd6b37efd11833893c3e12447a4457b096b0"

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

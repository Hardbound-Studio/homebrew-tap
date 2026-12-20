cask "sortbook" do
  version "1.0.15"
  sha256 "4e4d50512eb12a4af062ef9cd3f8c4a7def84c86b2d111e7b41c5a98fb64937c"

  url "https://sortbook.app/download/Sortbook_#{version}_aarch64.dmg"
  name "Sortbook"
  desc "Move the files in your folders into subfolders by type, month or year"
  homepage "https://sortbook.app/"

  livecheck do
    url "https://sortbook.app/download/"
    regex(/Sortbook[._-]v?(\d+(?:\.\d+)+)[._-]aarch64\.dmg/i)
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Sortbook.app"

  zap trash: [
    "~/Library/Application Support/com.hardboundstudio.sortbook",
    "~/Library/Caches/com.hardboundstudio.sortbook",
    "~/Library/Preferences/com.hardboundstudio.sortbook.plist",
    "~/Library/WebKit/com.hardboundstudio.sortbook",
  ]
end

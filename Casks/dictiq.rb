cask "dictiq" do
  version "0.5.7"
  sha256 "39021a769ad542852bb1740852a294e01d324bb602554e40a7c67b9fb069120a"

  url "https://models.dictiq.app/downloads/Dictiq-#{version}-macOS.zip"
  name "Dictiq"
  desc "On-device dictation"
  homepage "https://dictiq.app/"

  livecheck do
    url "https://dictiq.app/"
    regex(/Dictiq[._-]v?(\d+(?:\.\d+)+)[._-]macOS\.zip/i)
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Dictiq.app"

  zap trash: [
    "~/Library/Application Support/Dictiq",
    "~/Library/Application Support/app.dictiq.desktop",
    "~/Library/Caches/app.dictiq.desktop",
    "~/Library/Preferences/app.dictiq.desktop.plist",
  ]
end

cask "dictiq" do
  version "0.5.5"
  sha256 "f9ea51f12881809b1c747c390ef876f415c4981191df3e7119887d7f9b8ae0e7"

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

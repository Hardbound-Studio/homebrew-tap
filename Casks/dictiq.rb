cask "dictiq" do
  version "0.5.4"
  sha256 "49db4cdf2e76dde5a7e04df8571a6f0bf7a0378853b035bd576c8e4410de2d1c"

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

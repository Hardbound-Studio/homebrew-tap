cask "clipverb" do
  version "0.5.17"
  sha256 "a705de85426e61abfce57c8211b28c968f4cf7c355a503f542be6774d5c8253c"

  url "https://downloads.clipverb.app/Clipverb_#{version}_universal.dmg"
  name "Clipverb"
  desc "Turn a video link into organised Markdown notes in your vault"
  homepage "https://clipverb.app/"

  livecheck do
    url "https://clipverb.app/download/"
    regex(/Clipverb[._-]v?(\d+(?:\.\d+)+)[._-]universal\.dmg/i)
  end

  auto_updates true
  depends_on macos: :monterey

  app "Clipverb.app"
end

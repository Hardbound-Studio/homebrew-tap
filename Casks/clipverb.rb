cask "clipverb" do
  version "0.5.33"
  sha256 "0a58247ace774deb3c60456ab5267d95ac44925779d159f7ea5109038c0f87a3"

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

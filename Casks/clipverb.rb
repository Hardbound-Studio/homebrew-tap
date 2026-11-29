cask "clipverb" do
  version "0.5.9"
  sha256 "027a00d6ca89da2a04d7e31c342de83fc3808a2dbb9e54345889fa8bf417c6f7"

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

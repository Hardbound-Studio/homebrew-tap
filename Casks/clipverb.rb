cask "clipverb" do
  version "0.5.11"
  sha256 "ec08ba57d2b164692ef50a2683d5410983b6518825b999c86a14226ecf1be9f8"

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

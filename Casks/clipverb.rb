cask "clipverb" do
  version "0.5.35"
  sha256 "e46c141487c101df12083377d6d6c3bf9f5bcaef645b236a3731c864e7c9f254"

  url "https://downloads.clipverb.app/Clipverb_#{version}_universal.dmg"
  name "Clipverb"
  desc "Turn a video link into organised Markdown notes in your vault"
  homepage "https://clipverb.app/"

  livecheck do
    url "https://clipverb.app/download/"
    regex(/Clipverb[._-]v?(\d+(?:\.\d+)+)[._-]universal\.dmg/i)
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Clipverb.app"
end

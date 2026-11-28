cask "clipverb" do
  version "0.5.8"
  sha256 "abe0949af69bb327b016080e35800dc141dc36313f05e8656ec8caf6e8a4d023"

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

cask "copyshelf" do
  version "0.3.11"
  sha256 "84847ca59f3ba8661eebcb29c6159afe576adad401283679a8c4b365c23f678e"

  url "https://downloads.copyshelf.app/CopyShelf-#{version}-mac.zip"
  name "CopyShelf"
  desc "Clipboard manager that sorts what you copy into tabs"
  homepage "https://copyshelf.app/"

  livecheck do
    url "https://copyshelf.app/download/"
    regex(/CopyShelf[._-]v?(\d+(?:\.\d+)+)[._-]mac\.zip/i)
  end

  auto_updates true
  depends_on macos: :ventura

  app "CopyShelf.app"
end

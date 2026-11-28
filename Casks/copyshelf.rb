cask "copyshelf" do
  version "0.3.5"
  sha256 "b3d73af348b246814e2957b55beb85f6dcb1bf74f8e6a8a23880063795418402"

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

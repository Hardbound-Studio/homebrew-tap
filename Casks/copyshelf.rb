cask "copyshelf" do
  version "0.3.12"
  sha256 "0d8b191356658fe1317023e1b7157e6283977386826ca1b65352a3b60afeaec8"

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

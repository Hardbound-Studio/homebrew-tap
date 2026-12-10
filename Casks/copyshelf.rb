cask "copyshelf" do
  version "0.3.7"
  sha256 "cdbdea5ad20c2b64a22290b647f0d1f28cd0a5e63c430ee195fb8870a6d67d03"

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

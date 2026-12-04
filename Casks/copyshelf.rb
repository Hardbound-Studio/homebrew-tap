cask "copyshelf" do
  version "0.3.6"
  sha256 "912d40545058ff3446cfb14914c0cae8fa2c1dbdd571bbc8fc0d17e30c3e0a65"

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

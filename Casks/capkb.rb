cask "capkb" do
  version "0.7.6"
  sha256 "41e057979bb7647792e3eb27706dded87941929e313d28a83ab0e3cbb2f2e6c9"

  url "https://downloads.capkb.app/CapKB-#{version}-mac.zip"
  name "CapKB"
  desc "Compress images in bulk to a kilobyte limit"
  homepage "https://capkb.app/"

  livecheck do
    url "https://capkb.app/download/"
    regex(/CapKB[._-]v?(\d+(?:\.\d+)+)[._-]mac\.zip/i)
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "CapKB.app"
end

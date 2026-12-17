cask "capkb" do
  version "0.6.3"
  sha256 "79e161ffe4b7a3d370271da4cfe5f0548a4a13fa4c4850789f40e5e26e263749"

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

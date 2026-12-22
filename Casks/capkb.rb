cask "capkb" do
  version "0.7.1"
  sha256 "786cd24f2330fe55c76522773a2144bab1cdcb2df777f890485b2e4724f3133f"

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

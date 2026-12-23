cask "capkb" do
  version "0.7.4"
  sha256 "65625f5fa3c73d3fca75b31bbfe57d3415e61204f26960f19e0c294945dfb591"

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

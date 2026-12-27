cask "capkb" do
  version "0.7.7"
  sha256 "e6bb3666892de2162d70e7db012496d1708827fea14db5eac7b96bfbb4ee6a6b"

  url "https://downloads.capkb.app/CapKB-#{version}-mac.zip"
  name "CapKB"
  desc "Compress images in bulk to a kilobyte limit"
  homepage "https://capkb.app/"

  livecheck do
    url "https://capkb.app/download/"
    regex(/CapKB[._-]v?(\d+(?:\.\d+)+)[._-]mac\.zip/i)
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "CapKB.app"
end

cask "capkb" do
  version "0.7.5"
  sha256 "591dc0850b7bf0f015a9f3377a6b76d725e6d64a76518fa3f89a4b913138004c"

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

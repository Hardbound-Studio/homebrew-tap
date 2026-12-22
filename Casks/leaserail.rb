cask "leaserail" do
  version "0.2.3"
  sha256 "6563ea436a41d34ed027d715dafb5407c22e4a279b2b6e0492ccd0008bceb2c1"

  url "https://downloads.leaserail.app/LeaseRail-#{version}-mac.zip"
  name "LeaseRail"
  desc "Turn a folder of tenancy contracts into clean data"
  homepage "https://leaserail.app/"

  livecheck do
    url "https://leaserail.app/download/"
    regex(/LeaseRail[._-]v?(\d+(?:\.\d+)+)[._-]mac\.zip/i)
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "LeaseRail.app"
end

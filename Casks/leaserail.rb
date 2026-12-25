cask "leaserail" do
  version "0.2.4"
  sha256 "947214510a65c906a3248e0122a380a56bdb59f3aece9b362890b9116bbb9bb0"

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

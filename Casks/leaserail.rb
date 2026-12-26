cask "leaserail" do
  version "0.2.5"
  sha256 "32f1713daacac6a34284168f4ee8d7fcf8b8be996a7bacbc97a3f013db1cbc12"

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

cask "leaserail" do
  version "0.2.6"
  sha256 "b34e8343fb91924d0b4b2eaa96ba2db9b9ef5c92a6027a085c910aa8dbcff98f"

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

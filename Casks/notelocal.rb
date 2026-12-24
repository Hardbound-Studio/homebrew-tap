cask "notelocal" do
  version "0.1.27"
  sha256 "6458fb97965fc1313a043515c58f7ca586a897d0e6c6ac24ef2f91ef747336ac"

  url "https://hardboundstudio.com/downloads/notelocal/Notelocal-#{version}-mac.zip"
  name "Notelocal"
  desc "Private thread for your own devices"
  homepage "https://hardboundstudio.com/apps/notelocal/"

  livecheck do
    url "https://hardboundstudio.com/apps/notelocal/"
    regex(/Notelocal[._-]v?(\d+(?:\.\d+)+)[._-]mac\.zip/i)
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Notelocal.app"
end

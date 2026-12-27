cask "notelocal" do
  version "0.1.28"
  sha256 "4976ae75765d467bd6330cfc2aa3be084271d2fcec2c1b94a8276dffd3fd6e33"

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

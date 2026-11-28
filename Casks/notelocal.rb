cask "notelocal" do
  version "0.1.14"
  sha256 "79de31cb966ad3b41a23df3a1bb97586d8a99e9fc426f3e93b57ae036d89a2f7"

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

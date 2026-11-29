cask "notelocal" do
  version "0.1.16"
  sha256 "ec1e29187fd60d010cb7ca7677c703ed9e9df134a96321f6d5c3dd6a45e9d829"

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

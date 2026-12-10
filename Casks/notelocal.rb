cask "notelocal" do
  version "0.1.25"
  sha256 "b0745dc545bcaebec34f8d4c4608daa85233047d6ed5c7ac492645b69972c9c2"

  url "https://hardboundstudio.com/downloads/notelocal/Notelocal-#{version}-mac.zip"
  name "Notelocal"
  desc "Private thread for your own devices"
  homepage "https://hardboundstudio.com/apps/notelocal/"

  livecheck do
    url "https://hardboundstudio.com/apps/notelocal/"
    regex(/Notelocal[._-]v?(\d+(?:\.\d+)+)[._-]mac\.zip/i)
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Notelocal.app"
end

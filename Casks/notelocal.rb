cask "notelocal" do
  version "0.1.26"
  sha256 "b86e4c0958cbc660ecbcd25eac9b489feee363a4962aa5aa570cf20941640c9f"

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

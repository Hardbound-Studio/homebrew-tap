cask "reopen" do
  version "0.2.15"
  sha256 "f190b31b3eb10ea5d43c4809604f956c73da9d9840175ee6f7c40f798e20757b"

  url "https://downloads.reopenpdf.app/mac/Reopen_#{version}_aarch64_direct.zip"
  name "Reopen"
  desc "Convert PDFs to Excel and Word, with the printed totals checked"
  homepage "https://reopenpdf.app/"

  livecheck do
    url "https://reopenpdf.app/download/"
    regex(/Reopen[._-]v?(\d+(?:\.\d+)+)[._-]aarch64[._-]direct\.zip/i)
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Reopen.app"
end

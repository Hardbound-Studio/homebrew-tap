cask "booksrail" do
  version "1.1.4"
  sha256 "a987479854288311129c3a1fa5db82be731441f55944264b37aad001dbcc45e8"

  url "https://downloads.booksrail.app/BooksRail-#{version}-mac.dmg"
  name "BooksRail"
  desc "Accounting and reporting for real estate"
  homepage "https://booksrail.app/"

  livecheck do
    url "https://booksrail.app/download/"
    regex(/BooksRail[._-]v?(\d+(?:\.\d+)+)[._-]mac\.dmg/i)
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "BooksRail.app"
end

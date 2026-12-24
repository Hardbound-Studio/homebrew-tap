cask "booksrail" do
  version "1.1.1"
  sha256 "268cc0ab91177a7262505c4f1ee3225e07f692bdaf95d1e78680fd03d06e568c"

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

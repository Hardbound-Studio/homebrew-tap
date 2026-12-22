cask "booksrail" do
  version "1.1.0"
  sha256 "f3890ab867b8e4133746b1903ef6f688580fa3ef9fbb49d03c21a3ae54528b19"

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

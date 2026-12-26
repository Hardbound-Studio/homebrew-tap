cask "booksrail" do
  version "1.1.3"
  sha256 "2bbe187f7942b5c060fd5788b5e8ed82d29d4466ad37262c1370ea332433b4fd"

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

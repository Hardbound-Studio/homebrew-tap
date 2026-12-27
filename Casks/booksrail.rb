cask "booksrail" do
  version "1.1.5"
  sha256 "f8853c1cc2e46a5ab615016cdead8e0d2d6590046f1d093d8c9948486369d13a"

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

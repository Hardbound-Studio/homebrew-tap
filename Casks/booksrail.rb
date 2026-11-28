cask "booksrail" do
  version "1.0.0"
  sha256 "2c74fd706cf7c911f26b889353715ed6489b30a5835551d2d83ee512ff900271"

  url "https://downloads.booksrail.app/BooksRail-#{version}-mac.zip"
  name "BooksRail"
  desc "Accounting and reporting for real estate"
  homepage "https://booksrail.app/"

  livecheck do
    url "https://booksrail.app/download/"
    regex(/BooksRail[._-]v?(\d+(?:\.\d+)+)[._-]mac\.zip/i)
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "BooksRail.app"
end

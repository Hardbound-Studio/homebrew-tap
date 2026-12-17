cask "reopen" do
  version "0.2.19,702726e"
  sha256 "d19937d777832c714da361ead38919ba5ff9260f2b1b759c57db613f1d305c99"

  url "https://downloads.reopenpdf.app/mac/#{version.csv.first}-#{version.csv.second}/Reopen_#{version.csv.first}_aarch64_direct.zip"
  name "Reopen"
  desc "Convert PDFs to Excel and Word, with the printed totals checked"
  homepage "https://reopenpdf.app/"

  livecheck do
    url "https://reopenpdf.app/download/"
    regex(%r{/mac/v?(\d+(?:\.\d+)+)-(\h+)/Reopen[._-]v?\d+(?:\.\d+)+[._-]aarch64[._-]direct\.zip}i)
    strategy :page_match do |page, regex|
      page.scan(regex).map { |match| "#{match[0]},#{match[1]}" }
    end
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Reopen.app"
end

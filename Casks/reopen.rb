cask "reopen" do
  version "0.2.21,d25eee2"
  sha256 "ee23a2126d467962f06932bfce41548ab59f5dca93227989ee7e0270f4406080"

  url "https://downloads.reopenpdf.app/mac/#{version.csv.first}-#{version.csv.second}/Reopen_#{version.csv.first}_aarch64.dmg"
  name "Reopen"
  desc "Convert PDFs to Excel and Word, with the printed totals checked"
  homepage "https://reopenpdf.app/"

  livecheck do
    url "https://reopenpdf.app/download/"
    regex(%r{/mac/v?(\d+(?:\.\d+)+)-(\h+)/Reopen[._-]v?\d+(?:\.\d+)+[._-]aarch64\.dmg}i)
    strategy :page_match do |page, regex|
      page.scan(regex).map { |match| "#{match[0]},#{match[1]}" }
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Reopen.app"
end

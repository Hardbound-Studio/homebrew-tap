cask "reopen" do
  version "0.2.27,8a07997"
  sha256 "11a873ea75aad7d97c209cb4725a62b8f9501851e57ba207f53e6d5cebaf1d68"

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

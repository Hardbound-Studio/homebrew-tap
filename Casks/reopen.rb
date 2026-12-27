cask "reopen" do
  version "0.2.28,1d24eea"
  sha256 "069cc5eaf8666449f54178359ebaa55ec0cb5c11eb9e0772b17e31186f86e1ac"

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

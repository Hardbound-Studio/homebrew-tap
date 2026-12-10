cask "reopen" do
  version "0.2.17,4b2a33c"
  sha256 "5061e1f3fbb75ffd0733c840120afc9a2a96358290edde89e5474a6d2b16bcdd"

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

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Reopen.app"
end

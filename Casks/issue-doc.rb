cask "issue-doc" do
  version "1.0.4"
  sha256 "f162684254bb16a2e1106905c7a5695923da13bc12def0ce2514a8241b6ba463"

  url "https://downloads.issuedoc.app/IssueDoc-#{version}-aarch64.dmg"
  name "Issue Doc"
  desc "Issue letters, certificates and invoices on your letterhead"
  homepage "https://issuedoc.app/"

  livecheck do
    url "https://issuedoc.app/download/"
    regex(/IssueDoc[._-]v?(\d+(?:\.\d+)+)[._-]aarch64\.dmg/i)
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Issue Doc.app"
end

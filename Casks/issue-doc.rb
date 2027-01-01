cask "issue-doc" do
  version "1.0.5"
  sha256 "6fb902cd0bfb46dde4fae898ac85ca519d1e4c2194a0179b501435d07f821319"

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

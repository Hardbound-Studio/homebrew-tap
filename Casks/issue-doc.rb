cask "issue-doc" do
  version "1.0.2"
  sha256 "0222e2f2ffd0ee1e7563eacc74b6f8f50169d371f0b5ee8c7b5c8254ae489599"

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

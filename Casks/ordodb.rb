# Homebrew cask for OrdoDB.
#
# Today (OrdoDB not yet signed with an Apple Developer ID) this can only live
# in your own tap, a public repo named emillz/homebrew-ordodb. People install with:
#   brew tap emillz/ordodb && brew trust emillz/ordodb && brew install --cask ordodb
# Once the Mac app is signed and notarized, the same file can be submitted to
# the official Homebrew/homebrew-cask repo.

cask "ordodb" do
  version "1.2.11"
  # Checksum of the .dmg (GitHub shows it as the file's "digest" on the release)
  sha256 "47b8db4f892b644f4ac5643249e348616f3b9ffa386fdf7b7456f4c8798ea868"

  url "https://github.com/emillz/ordodb-releases/releases/download/v#{version}/OrdoDB-#{version}-mac-universal.dmg"
  name "OrdoDB"
  desc "Database client for MySQL, PostgreSQL, SQLite, SQL Server and more"
  homepage "https://ordodb.app/"

  # New versions are found from the newest GitHub release
  livecheck do
    url :url
    strategy :github_latest
  end

  # OrdoDB updates itself, so brew leaves updating to the app
  auto_updates true
  # Electron 38 needs macOS 12 Monterey or newer
  depends_on macos: :monterey

  app "OrdoDB.app"

  # "brew uninstall --zap ordodb" also removes settings and saved connections
  zap trash: [
    "~/Library/Application Support/OrdoDB",
    "~/Library/LaunchAgents/com.ordodb.app.scheduler.plist",
    "~/Library/Logs/OrdoDB",
    "~/Library/Preferences/com.greatcompanion.ordodb.plist",
    "~/Library/Saved Application State/com.greatcompanion.ordodb.savedState",
  ]
end

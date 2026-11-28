cask "tabletist" do
  version "0.8.0"
  sha256 "6cfab6bf960c134284df94df4b20f45d397fff40f1cbb31e5c39c4b7d632c397"

  url "https://github.com/igor-alexandrov/tabletist/releases/download/v#{version}/tabletist-v#{version}-macos-universal.dmg"
  name "Tabletist"
  desc "Native database client for PostgreSQL, MySQL, SQLite and BigQuery"
  homepage "https://igor.works/tabletist/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Tabletist.app"

  zap trash: [
    "~/.tabletist",
    "~/Library/Application Support/dev.tabletist.Tabletist",
    "~/Library/Caches/dev.tabletist.Tabletist",
    "~/Library/Preferences/dev.tabletist.Tabletist.plist",
    "~/Library/Saved Application State/dev.tabletist.Tabletist.savedState",
  ]
end

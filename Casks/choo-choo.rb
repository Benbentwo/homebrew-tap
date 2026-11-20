cask "choo-choo" do
  arch arm: "arm64", intel: "x64"

  version "0.4.0"
  sha256 arm:   "9896c67c50ed525d3a112a967ed83a8112f151d20278605673f9fd60f47112a6",
         intel: "9bd8740450827b342bea7d4c1424f3eb1339f20a41699a8a2ec8a07d6f6a9466"

  url "https://github.com/Benbentwo/choo-choo/releases/download/v#{version}/ChooChoo-#{version}-#{arch}.dmg"
  name "Choo Choo"
  desc "Run parallel Claude Code agents in git worktrees"
  homepage "https://github.com/Benbentwo/choo-choo"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true

  depends_on macos: ">= :monterey"

  app "Choo Choo.app"

  zap trash: [
    "~/Library/Application Support/Choo Choo",
    "~/Library/Caches/choo-choo-updater",
    "~/Library/Caches/dev.benbentwo.choochoo",
    "~/Library/Caches/dev.benbentwo.choochoo.ShipIt",
    "~/Library/Logs/Choo Choo",
    "~/Library/Preferences/dev.benbentwo.choochoo.plist",
    "~/Library/Saved Application State/dev.benbentwo.choochoo.savedState",
  ]
end

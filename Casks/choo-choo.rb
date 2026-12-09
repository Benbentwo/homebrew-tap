cask "choo-choo" do
  arch arm: "arm64", intel: "x64"

  version "0.5.0"
  sha256 arm:   "1c173c48546486d96b713d9a71926190a2bfb80e04d71a1c0cb1899a80c4c523",
         intel: "8f1ac8c2b7840dc70d45291ea9bdaa109fdd86b720df2342b0b2d7dee0f9537a"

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

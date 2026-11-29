cask "tamiar" do
  version "0.1.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/tamiar-inc/homebrew-tap/releases/download/v#{version}/Tamiar_#{version}_universal.dmg"
  name "Tamiar"
  desc "Desktop client for Tamiar"
  homepage "https://tamiar.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Tamiar.app"

  zap trash: [
    "~/Library/Application Support/com.lanstar.tamiar",
    "~/Library/Caches/com.lanstar.tamiar",
    "~/Library/Preferences/com.lanstar.tamiar.plist",
    "~/Library/Saved Application State/com.lanstar.tamiar.savedState",
    "~/Library/WebKit/com.lanstar.tamiar",
  ]
end

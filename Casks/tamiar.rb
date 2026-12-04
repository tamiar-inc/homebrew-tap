cask "tamiar" do
  version "0.2.0"
  sha256 "2c04f001d3f565cfc4eabbac38399a4e64ab84585407f94f806762369c09ae9e"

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

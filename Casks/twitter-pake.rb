cask "twitter-pake" do
  version "3.23.0"
  sha256 "ca9634f7ac890ad2bcfa75b144e7f6e61471470402d80b17c73769247a1aeb38"

  url "https://github.com/tw93/Pake/releases/download/V#{version}/Twitter.dmg"
  name "Twitter"
  desc "Twitter web app packaged with Pake"
  homepage "https://github.com/tw93/Pake"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Twitter.app"

  zap trash: [
    "~/Library/Application Support/com.pake.a3b6e17",
    "~/Library/Caches/com.pake.a3b6e17",
    "~/Library/Preferences/com.pake.a3b6e17.plist",
    "~/Library/Saved Application State/com.pake.a3b6e17.savedState",
    "~/Library/WebKit/com.pake.a3b6e17",
  ]
end

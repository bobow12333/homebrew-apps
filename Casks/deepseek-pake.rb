cask "deepseek-pake" do
  version "3.22.0"
  sha256 "30334dae2965f006daacd5ffe06e149af6562158851434e7601defb828fe22a9"

  url "https://github.com/tw93/Pake/releases/download/V#{version}/DeepSeek.dmg"
  name "DeepSeek"
  desc "DeepSeek web app packaged with Pake"
  homepage "https://github.com/tw93/Pake"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "DeepSeek.app"

  zap trash: [
    "~/Library/Application Support/com.pake.a9a7d02",
    "~/Library/Caches/com.pake.a9a7d02",
    "~/Library/Preferences/com.pake.a9a7d02.plist",
    "~/Library/Saved Application State/com.pake.a9a7d02.savedState",
    "~/Library/WebKit/com.pake.a9a7d02",
  ]
end

cask "deepseek-pake" do
  version "3.23.0"
  sha256 "c9f74f15b0ec5c48a85ba3f9bbc8b3b86eb3510ddf48dfc2f6c186dbfdf43c38"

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

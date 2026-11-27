cask "deepseek-pake" do
  version "3.21.0"
  sha256 "f9cc2f9fc98045f69c11ee5d8d8cb102b928aad0e6ed4501a123c2603e1052b6"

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

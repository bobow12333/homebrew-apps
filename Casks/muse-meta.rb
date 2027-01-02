cask "muse-meta" do
  version "20.1"
  sha256 "3981097b07d9d793b6c2e4c9a21271602c044599d30cce49d5ffd88fcdbf1fb3"

  url "https://scontent-sea5-2.xx.fbcdn.net/v/t39.110568-6/10000000_1481150304221888_4071848857736018958_n.dmg?_nc_cat=103&_nc_map=urlgen_bucketless&ccb=1-7&_nc_sid=5954cd&_nc_ohc=sVU8GF0I5SYQ7kNvwF7Etvp&_nc_oc=Ado6k-_yQMq2yH4DuE9VIjjniBYrBFKzgpDb1qs3Pcj8KMDp_vedJ5YOAul8PCLv1SA&_nc_zt=14&_nc_ht=scontent-sea5-2.xx&_nc_gid=OM37Rj6wa6oLrwzp5O5q0A&_nc_ss=7b30f&oh=00_AQbKg8iOXGBBOhcjxSq5Z67moZ0lyfJDKgCsC7EZ22QjBA&oe=6B3E8CDC"
  name "Muse"
  desc "Meta's personal AI agent"
  homepage "https://ai.meta.com/muse/download/"

  livecheck do
    url "https://www.facebook.com/endo/release/appcast.xml?channel=production"
    strategy :sparkle, &:short_version
  end

  depends_on macos: :sequoia

  app "Muse.app"

  uninstall quit: "com.meta.endo"

  zap trash: [
    "~/Library/Application Support/com.meta.endo",
    "~/Library/Caches/com.meta.endo",
    "~/Library/HTTPStorages/com.meta.endo",
    "~/Library/Preferences/com.meta.endo.plist",
    "~/Library/WebKit/com.meta.endo",
  ]
end

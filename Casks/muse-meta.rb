cask "muse-meta" do
  version "20.1"
  sha256 "3981097b07d9d793b6c2e4c9a21271602c044599d30cce49d5ffd88fcdbf1fb3"

  url "https://scontent-nrt6-1.xx.fbcdn.net/v/t39.110568-6/10000000_1481150304221888_4071848857736018958_n.dmg?_nc_cat=103&_nc_map=urlgen_bucketless&ccb=1-7&_nc_sid=5954cd&_nc_ohc=o4g-i1oI2mkQ7kNvwHEReV5&_nc_oc=AdrQJ92hWm5Ck19_I-zNxV1PaysQYirax3X6dicypBCpaxuBvOuBQnuhgpO09qSTqAs&_nc_zt=14&_nc_ht=scontent-nrt6-1.xx&_nc_gid=o6ibPvO_IEuPXRGytXPZqQ&_nc_ss=7030f&oh=00_AQagyvCzJ9V88u2JVOG-i9GUkuP5ec9rRwn0onnesAp-Hg&oe=6B3BE9DC"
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

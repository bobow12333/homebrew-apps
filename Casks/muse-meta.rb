cask "muse-meta" do
  version "20.1"
  sha256 "3981097b07d9d793b6c2e4c9a21271602c044599d30cce49d5ffd88fcdbf1fb3"

  url "https://scontent-sjc3-1.xx.fbcdn.net/v/t39.110568-6/10000000_1481150304221888_4071848857736018958_n.dmg?_nc_cat=103&_nc_map=urlgen_bucketless&ccb=1-7&_nc_sid=5954cd&_nc_ohc=o4g-i1oI2mkQ7kNvwGpwxAo&_nc_oc=AdrX_Yv6emrKUq2n61_lrx-3HRldTLSJViFCQIDJ-EFzD0R2uP9quNUa1t_svWWxd6c&_nc_zt=14&_nc_ht=scontent-sjc3-1.xx&_nc_gid=de1Hd5WgrPui7Tr0YOCN_g&_nc_ss=7b30f&oh=00_AQa3VbafelvI3_DEhGTNZVoCmHNA8u8Hs7C9bfeLf-O7Bg&oe=6B3C929C"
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

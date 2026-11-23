cask "ima-copilot" do
  version "2.6.20,5395"
  sha256 "5c58ab1c4e543013e11eaa4f19fb3f9be2fe10585fe0ebe0abc11ab3956d3c4d"

  url "https://app-dl.ima.qq.com/mac_channel/ima.copilot_universal_1018_2.6.20_5395.dmg"
  name "ima.copilot"
  desc "Tencent AI knowledge assistant"
  homepage "https://ima.qq.com/"

  livecheck do
    url "https://ima.qq.com/cgi-bin/fe_config_proxy/get_rainbow_config?group=ima-download-config&key=download-config"
    strategy :json do |json|
      url = JSON.parse(json["value"]).dig("official", "mac", "url")
      match = url&.match(/_(\d+(?:\.\d+)+)_(\d+)\.dmg$/i)
      match && "#{match[1]},#{match[2]}"
    end
  end

  depends_on macos: :monterey

  app "ima.copilot.app"
end

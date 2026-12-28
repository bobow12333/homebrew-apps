cask "ima-copilot" do
  version "2.7.1,5550"
  sha256 "ea40cbb355e6946e9c175ba3a46538a289b3359fe4c05ffd406cdc184d087bbe"

  url "https://app-dl.ima.qq.com/mac_channel/ima.copilot_universal_1018_2.7.1_5550.dmg"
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

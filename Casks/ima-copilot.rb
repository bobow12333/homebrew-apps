cask "ima-copilot" do
  version "2.6.19,5364"
  sha256 "814841cb8408a03a098f23f7f024a673eef2ef4db3ba34b964d1840e3ad31880"

  url "https://app-dl.ima.qq.com/mac_channel/ima.copilot_universal_1018_2.6.19_5364.dmg"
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

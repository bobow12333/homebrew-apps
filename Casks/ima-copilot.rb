cask "ima-copilot" do
  version "2.6.21,5411"
  sha256 "aab7cf0d9ffd147940558fd6b74134707b7ddbb7a24bb0e1584d63ce939c7d9d"

  url "https://app-dl.ima.qq.com/mac_channel/ima.copilot_universal_1018_2.6.21_5411.dmg"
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

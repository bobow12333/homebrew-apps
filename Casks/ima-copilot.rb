cask "ima-copilot" do
  version "2.6.16,5304"
  sha256 "65646360efed62c4c4be4b8f6bc30254f9e67aa51a035909d507b3118d949dd1"

  url "https://app-dl.ima.qq.com/mac_channel/ima.copilot_universal_1018_2.6.16_5304.dmg"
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

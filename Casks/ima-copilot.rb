cask "ima-copilot" do
  version "2.7.0,5512"
  sha256 "cbc2ce79177b664c7a5a10d2860722036ff2a602637e307770254194168beae5"

  url "https://app-dl.ima.qq.com/mac_channel/ima.copilot_universal_1018_2.7.0_5512.dmg"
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

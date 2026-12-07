cask "ima-copilot" do
  version "2.6.22,5432"
  sha256 "2d392f9b2d318ab3c8087f6ef7c5be9d1d05e4c4039ccb0a1a3bcd8a448d2af8"

  url "https://app-dl.ima.qq.com/mac_channel/ima.copilot_universal_1018_2.6.22_5432.dmg"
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

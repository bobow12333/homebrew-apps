cask "ima-copilot" do
  version "2.6.19,5356"
  sha256 "02786f7a22c6fc578e8dfc47347347285e90d731a27772a8fa1b8480816fe01f"

  url "https://app-dl.ima.qq.com/mac_channel/ima.copilot_universal_1018_2.6.19_5356.dmg"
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

cask "popagent" do
  version "1.1.11"

  on_arm do
    sha256 "4fd00adafbaf7eb789e10077b588d13e33f2c4e28d894f71862170385250f785"
    url "https://download.popagent.ai/uploads/files/1626/PopAgent-#{version}.dmg"
  end

  on_intel do
    sha256 "f9328a66a3e43b7d1ae58f93ace475d7207e591f0335b9f9a21c38ce2873be79"
    url "https://download.popagent.ai/uploads/files/1625/PopAgent-#{version}-x86_64.dmg"
  end

  name "PopAgent"
  desc "Native AI agent for macOS"
  homepage "https://popagent.ai/"

  livecheck do
    url "https://popagent.ai/download/"
    regex(/softwareVersion["']?\s*:\s*["'](\d+(?:\.\d+)+)/i)
    strategy :page_match
  end

  depends_on macos: :sequoia

  app "PopAgent.app"
end

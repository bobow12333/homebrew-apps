cask "popagent" do
  version "1.1.14"

  on_arm do
    sha256 "e5c7c8fa813db7fee697763fa73683fcfd941d3bf3baaa4db4c36b5f1b974668"
    url "https://download.popagent.ai/uploads/files/1646/PopAgent-#{version}.dmg"
  end

  on_intel do
    sha256 "84dcc592596968efb9e05c0a9414845acce02c9923658e8700ffeba09e931875"
    url "https://download.popagent.ai/uploads/files/1647/PopAgent-#{version}-x86_64.dmg"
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

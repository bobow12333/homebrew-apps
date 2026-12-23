cask "popagent" do
  version "1.1.16"

  on_arm do
    sha256 "d86c5152e47e7e7a040770c771f865bc3f2fbe49318a056a5e40743477e7dd45"
    url "https://download.popagent.ai/uploads/files/1677/PopAgent-#{version}.dmg"
  end

  on_intel do
    sha256 "beac91835018a10c0ac39da544510d565cddf5730edca99a053e7142d3743bd1"
    url "https://download.popagent.ai/uploads/files/1677/PopAgent-#{version}-x86_64.dmg"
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

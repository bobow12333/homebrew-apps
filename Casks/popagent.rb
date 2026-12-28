cask "popagent" do
  version "1.4"

  on_arm do
    sha256 "19c9e61c11f6afd7ebb2399fe7fb0bd797d2dff635d307e9c7018232984f0877"
    url "https://download.popagent.ai/uploads/files/1749/PopAgent-#{version}.dmg"
  end

  on_intel do
    sha256 "67fd9d667986266054d2324f79bbf52857b173f14b6fc302c685b3175faff317"
    url "https://download.popagent.ai/uploads/files/1750/PopAgent-#{version}-x86_64.dmg"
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

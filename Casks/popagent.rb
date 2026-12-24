cask "popagent" do
  version "1.2"

  on_arm do
    sha256 "95aa88c57424d89e83abbd11af0b760d0f8aa4a7d613509f154c83f1c6fc0eba"
    url "https://download.popagent.ai/uploads/files/1691/PopAgent-#{version}.dmg"
  end

  on_intel do
    sha256 "b72442f46547a6fc68f242adaeab63295af55025218a0e7080e81919a65919a6"
    url "https://download.popagent.ai/uploads/files/1690/PopAgent-#{version}-x86_64.dmg"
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

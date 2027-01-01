cask "popagent" do
  version "1.7"

  on_arm do
    sha256 "e03ca3da2b3c5ebcfa0b1f3c5ef2e1e7a29b0875e0bbe55c80e43da7e8a77d35"
    url "https://download.popagent.ai/uploads/files/1811/PopAgent-#{version}.dmg"
  end

  on_intel do
    sha256 "0c43a9ec4718ccb31f2d4022cfde965397c8846d12f292b7f36ba6259ac39ef1"
    url "https://download.popagent.ai/uploads/files/1812/PopAgent-#{version}-x86_64.dmg"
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

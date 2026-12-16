cask "popagent" do
  version "1.1.10"

  on_arm do
    sha256 "ffad17e518e91b1b43c7e1e5fd3a6f74ef90c3b53930cb068c6dfece82e3aac4"
    url "https://download.popagent.ai/uploads/files/1613/PopAgent-#{version}.dmg"
  end

  on_intel do
    sha256 "e3203e387b6fc2b4bcb2458cd3b569c0f27de69a1577c6d09df4939a2be16df5"
    url "https://download.popagent.ai/uploads/files/1614/PopAgent-#{version}-x86_64.dmg"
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

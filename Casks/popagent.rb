cask "popagent" do
  version "1.1.15"

  on_arm do
    sha256 "753cb0c8c7fd9293c16fa25bf326bdc67b27f0b147e80699b15776dcfc529631"
    url "https://download.popagent.ai/uploads/files/1664/PopAgent-#{version}.dmg"
  end

  on_intel do
    sha256 "80905fdfa9c46d4f2f14d19fc6b71b6c268ff976a48c26489c6cc51388bb0a68"
    url "https://download.popagent.ai/uploads/files/1664/PopAgent-#{version}-x86_64.dmg"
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

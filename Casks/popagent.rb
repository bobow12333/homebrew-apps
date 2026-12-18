cask "popagent" do
  version "1.1.12"

  on_arm do
    sha256 "f7aa938f3000a515ea915bdc1959e0d1d2b5e26db7c49c36ec47060d4977c25b"
    url "https://download.popagent.ai/uploads/files/1635/PopAgent-#{version}.dmg"
  end

  on_intel do
    sha256 "0d7858b98bb0a1c8422973ab5aef1e84bbed642825da84cb3192c23ae0c984e4"
    url "https://download.popagent.ai/uploads/files/1635/PopAgent-#{version}-x86_64.dmg"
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

cask "popagent" do
  version "1.3"

  on_arm do
    sha256 "ae17b2cc73eb2f5bd4a6bbcb503fb600b705a38aa34189037f69e37bf88bd9db"
    url "https://download.popagent.ai/uploads/files/1710/PopAgent-#{version}.dmg"
  end

  on_intel do
    sha256 "535e19d610700b674efb6fb05aa04f68556a74f14818fea48f91ef8ade211e72"
    url "https://download.popagent.ai/uploads/files/1710/PopAgent-#{version}-x86_64.dmg"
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

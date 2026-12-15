cask "popagent" do
  version "1.1.9"

  on_arm do
    sha256 "e1ad7f702a7fd239aaebc924aa75790e4286a2867962e6d089159e21718023ad"
    url "https://download.popagent.ai/uploads/files/1606/PopAgent-#{version}.dmg"
  end

  on_intel do
    sha256 "6095cc6cd2de5b0e9ac7ffde99ad6dea7ea219519cf399f3aecd4029a8f0493d"
    url "https://download.popagent.ai/uploads/files/1605/PopAgent-#{version}-x86_64.dmg"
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

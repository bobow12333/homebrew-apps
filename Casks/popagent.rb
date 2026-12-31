cask "popagent" do
  version "1.6"

  on_arm do
    sha256 "5b86f9dc68dd92b2ce0b0eeba2ac5344a254b924a021a69ae7894c3c4f748117"
    url "https://download.popagent.ai/uploads/files/1793/PopAgent-#{version}.dmg"
  end

  on_intel do
    sha256 "7d0fe73c88a2c433c3ced5933f0e116766a55406f4236cb9823d5d8a092f7bb9"
    url "https://download.popagent.ai/uploads/files/1793/PopAgent-#{version}-x86_64.dmg"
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

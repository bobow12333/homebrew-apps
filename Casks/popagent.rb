cask "popagent" do
  version "1.1.13"

  on_arm do
    sha256 "4da6dc0c5e98b1b98250e608e8080a48d0d8062b196bc96d162015e67dd50400"
    url "https://download.popagent.ai/uploads/files/1642/PopAgent-#{version}.dmg"
  end

  on_intel do
    sha256 "2d80b32932df23a6aad570ad0684ba54810d2925e2d887837ee02195cf0358c8"
    url "https://download.popagent.ai/uploads/files/1642/PopAgent-#{version}-x86_64.dmg"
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

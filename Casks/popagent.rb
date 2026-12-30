cask "popagent" do
  version "1.5"

  on_arm do
    sha256 "e1863a271503a7bae2f2a05f8f2a44c91c0e77aeb48b792173dc405b87d3c2be"
    url "https://download.popagent.ai/uploads/files/1768/PopAgent-#{version}.dmg"
  end

  on_intel do
    sha256 "21f2694b44d0d2f3d6885d8bc5ea7462444efb04f22e1ea7e39d2b3ff76beb17"
    url "https://download.popagent.ai/uploads/files/1769/PopAgent-#{version}-x86_64.dmg"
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

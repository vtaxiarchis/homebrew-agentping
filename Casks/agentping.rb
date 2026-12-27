cask "agentping" do
  version "1.6.0"
  sha256 "70cc39200bf094de9a39d1e28dd4a58694cf88c4f078cfb99a55c07103ba9a7f"

  url "https://github.com/vtaxiarchis/agentping/releases/download/v#{version}/AgentPing-macOS-universal.zip"
  name "AgentPing"
  desc "Native macOS menu bar app that pings you when a CLI AI agent needs attention"
  homepage "https://github.com/vtaxiarchis/agentping"

  app "AgentPing.app"

  depends_on macos: ">= :ventura"

  # Ad-hoc signed: Gatekeeper prompts once the first time it's opened.
  zap trash: [
    "~/Applications/AgentPing.app",
    "~/Library/Preferences/com.agentping.app.plist",
    "~/Library/Preferences/com.vtaxiarchis.agentping.plist",
    "~/.agentping",
  ]
end

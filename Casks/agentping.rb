cask "agentping" do
  version "1.8.0"
  sha256 "764bc3901fe00918fb474ec9cf0c769e2c2d133aa45ec4c7632492db19de6845"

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

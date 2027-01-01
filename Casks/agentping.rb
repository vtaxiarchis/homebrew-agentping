cask "agentping" do
  version "1.8.1"
  sha256 "2125056cb6fd4e1d323d420d750ec635a1fac841e5890fc3164afee21b1220f9"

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

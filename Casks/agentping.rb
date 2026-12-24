cask "agentping" do
  version "1.3.0"
  sha256 "4c93dc2f86c72cdb07d01ce23ca7a1ad5b5393a0414f9599a72737f80ced84fb"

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

cask "agentping" do
  version "1.0.0"
  sha256 "9baa3040484d635de3a9331ecd4c668ff6ed6b2bdf278ae50ae3d672354b9848"

  url "https://github.com/vtaxiarchis/AgentPing/releases/download/v#{version}/AgentPing-macOS-universal.zip"
  name "AgentPing"
  desc "Native macOS menu bar app that pings you when a CLI AI agent needs attention"
  homepage "https://github.com/vtaxiarchis/AgentPing"

  app "AgentPing.app"

  depends_on macos: ">= :ventura"

  # Ad-hoc signed: Gatekeeper prompts once the first time it's opened.
  zap trash: [
    "~/Applications/AgentPing.app",
    "~/Library/Preferences/com.agentping.app.plist",
    "~/.agentping",
  ]
end

cask "agentping" do
  version "1.2.1"
  sha256 "333e1a9da7cc3f3147b2fbf45f12edc04ecc6685f16551eb0e89e2ed728017a4"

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

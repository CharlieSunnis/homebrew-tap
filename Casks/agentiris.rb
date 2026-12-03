cask "agentiris" do
  version "1.0.4"
  sha256 "7f2ec29b9928b9a1e2815d2d2d2fdc8e10c0ea465303692f9fcbdc399397848c"

  url "https://github.com/CharlieSunnis/AgentIris/releases/download/v#{version}/AgentIris-#{version}-mac-arm64.dmg"
  name "AgentIris"
  desc "Native MagSafe 3 LED, top-edge glow, battery-safe clamshell no-sleep & iCloud phone push for AI Coding Agents"
  homepage "https://github.com/CharlieSunnis/AgentIris"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "AgentIris.app"

  caveats <<~EOS
    AgentIris is ad-hoc signed. If macOS Gatekeeper blocks the first launch, run:
      xattr -dr com.apple.quarantine /Applications/AgentIris.app
    Then open AgentIris from Applications and approve the one-time Touch ID prompt
    for MagSafe 3 LED & battery-safe clamshell no-sleep control.
  EOS

  zap trash: [
    "~/Library/Preferences/com.agentiris.macos.plist",
    "~/.agentiris",
  ]
end

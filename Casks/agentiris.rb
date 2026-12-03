cask "agentiris" do
  version "1.1.0"
  sha256 "ee16eedaeca2e8a6f60ee2525055bff32e058070e428a63715a161022e72ce2b"

  url "https://github.com/CharlieSunnis/AgentIris/releases/download/v#{version}/AgentIris-#{version}-mac-arm64.dmg"
  name "AgentIris"
  desc "Pure-native MagSafe 3 LED, 4-edge notch glow, battery-safe clamshell no-sleep & iCloud push for AI coding agents"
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

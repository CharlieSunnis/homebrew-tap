cask "agentiris" do
  version "1.2.0"
  sha256 "33574635bad45a310b400577ff19a3d653b73dd4ccedd3adb2216abc299135cb"

  url "https://github.com/CharlieSunnis/AgentIris/releases/download/v#{version}/AgentIris-#{version}-mac-arm64.dmg"
  name "AgentIris"
  desc "Ambient MagSafe 3 LED, 4-edge notch glow, and zero-app alerts for AI coding agents"
  homepage "https://github.com/CharlieSunnis/AgentIris"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "AgentIris.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/AgentIris.app"],
                   sudo: false
  end

  zap trash: [
    "~/.agentiris",
    "~/Library/Preferences/com.agentiris.macos.plist",
  ]
end

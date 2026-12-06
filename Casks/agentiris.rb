cask "agentiris" do
  version "1.3.1"
  sha256 "3d36f5ad4244a23012ab2be12888d242c759fc5b683e8a67be766ae7b5605fab"

  url "https://github.com/CharlieSunnis/AgentIris/releases/download/v#{version}/AgentIris-#{version}-mac-arm64.dmg"
  name "AgentIris"
  desc "Pure-native macOS Liquid Glass ambient monitor turning MagSafe 3 LED & screen edges into AI coding agent beacons"
  homepage "https://github.com/CharlieSunnis/AgentIris"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "AgentIris.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/AgentIris.app"],
                   sudo: false
  end

  zap trash: [
    "~/.agentiris",
    "~/Library/Preferences/com.agentiris.macos.plist",
  ]
end

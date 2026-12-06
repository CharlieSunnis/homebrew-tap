cask "agentiris" do
  version "1.3.0"
  sha256 "4d663974d3b7185bdc524cfe06c5b28ff903b692aaed1dc7d388ccc44b1f29a7"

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

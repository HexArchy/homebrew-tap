cask "hex-launcher" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.4.9"
  sha256 arm:   "527d14f0fd78d6c43389f35e75def3231e00ff920397e911722341fce7937c7e",
         intel: "adb0b1e866948f6a72dd8de35b854d527e92cc06c3ffd76e0cba25482299f678"

  url "https://github.com/HexArchy/hex-launcher/releases/download/v#{version}/HexLauncher-#{version}-darwin-#{arch}.dmg"
  name "Hex Launcher"
  desc "Console-style home screen for the games of all your launchers"
  homepage "https://github.com/HexArchy/hex-launcher"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :big_sur"

  app "Hex Launcher.app"

  zap trash: [
    "~/Library/Application Support/Hex Launcher",
    "~/Library/Caches/Hex Launcher",
    "~/Library/Caches/local.hex.launcher",
    "~/Library/LaunchAgents/local.hex.launcher.plist",
    "~/Library/Logs/Hex Launcher",
    "~/Library/Preferences/local.hex.launcher.plist",
    "~/Library/Saved Application State/local.hex.launcher.savedState",
    "~/Library/WebKit/local.hex.launcher",
  ]
end
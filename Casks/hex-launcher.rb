cask "hex-launcher" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.4.8"
  sha256 arm:   "aaba5a78264667a771771024ad5cb80028c3078834a831efe8629432cfa00b56",
         intel: "5b4e0ed72326b3aeac8f46e5c1cca89ace42196a19478f3cf3662c5234cf5c5e"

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
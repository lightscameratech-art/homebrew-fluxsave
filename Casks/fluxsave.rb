cask "fluxsave" do
  version "1.5.2"
  sha256 "6adb62a87b7e7ce4234f711bf7bc118c609bce1646fd53ba9f282023f513343c"

  url "https://github.com/lightscameratech-art/fluxsave/releases/download/v#{version}/FluxSave-#{version}-Mac-arm64.dmg"
  name "FluxSave"
  desc "Download and process permitted online media"
  homepage "https://github.com/lightscameratech-art/fluxsave"

  depends_on arch: :arm64

  app "FluxSave.app"

  zap trash: [
    "~/Library/Application Support/FluxSave",
    "~/Library/Preferences/com.electron.fluxsave.plist",
    "~/Library/Saved Application State/com.electron.fluxsave.savedState",
  ]
end

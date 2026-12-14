cask "fluxsave" do
  version "1.5.3"
  sha256 "53d518370ea9e830dcb10098e5652ae90a03085e17b50caa238cc8bc3ff595a4"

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

cask "relay-audio" do
  version "0.9.28"
  sha256 "260e78955a59b5701ae8d0421d86d9bf32d458cd1005157533b7f5648fd880f1"

  url "https://github.com/uzurpator011/Relay/releases/download/v#{version}/Relay-#{version}.dmg"
  name "Relay"
  desc "Route macOS apps to separate stereo outputs on one audio interface"
  homepage "https://github.com/uzurpator011/Relay"

  depends_on macos: :sonoma

  app "Relay.app"

  caveats <<~EOS
    Requires macOS 14.2 or later. This universal app is ad hoc signed and
    not notarized by Apple. Quit Relay before upgrading.
    No driver is included. If you use legacy RelayBus, switch macOS to
    your physical output and disable RelayBus in the old app before upgrading.
  EOS
end

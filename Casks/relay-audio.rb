cask "relay-audio" do
  version "0.9.10"
  sha256 "cb99d03cbd9204e0e793a4a516f74c0744bd819f14f718adc7b31c70c77bd7ba"

  url "https://github.com/uzurpator011/Relay/releases/download/v#{version}/Relay-#{version}.dmg"
  name "Relay"
  desc "Route macOS apps to separate stereo outputs on one audio interface"
  homepage "https://github.com/uzurpator011/Relay"

  depends_on macos: :sonoma

  app "Relay.app"

  caveats <<~EOS
    Requires macOS 14.2 or later. This universal app is ad hoc signed and
    not notarized by Apple. Quit Relay before upgrading.
    The optional RelayBus driver is managed separately in the Relay menu.
    Disable RelayBus and remove its driver there before uninstalling the app.
  EOS
end

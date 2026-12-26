cask "relay-audio" do
  version "0.9.13"
  sha256 "f1113064af507e7884532cf3e03cb7f8009b4853b10c883ee1c87b8030b78280"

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

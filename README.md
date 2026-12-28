# Relay for Homebrew

[Relay](https://github.com/uzurpator011/Relay) routes individual macOS apps to stereo outputs on a multichannel interface. This community tap installs the same universal DMG on Apple Silicon and Intel. Requires macOS 14.2 or later. The app is locally signed and has no Apple notarization.

```sh
brew tap uzurpator011/relay
brew trust --cask uzurpator011/relay/relay-audio
brew install --cask uzurpator011/relay/relay-audio
```

Quit Relay before upgrading. To update, run `brew update` followed by `brew upgrade --cask uzurpator011/relay/relay-audio`.

Relay 0.9.28 uses Core Audio process taps. No driver is included. If you use RelayBus, select your physical interface in macOS and disable RelayBus in the old app before upgrading. To remove the old driver, use the old app before upgrading.

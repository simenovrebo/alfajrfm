# Alfajr FM

Radio player for the Alfajr FM radio station: one SwiftUI app for iOS,
iPadOS and macOS, version 26.0 and later.

The app is made for blind listeners and is meant to be used with VoiceOver.
It plays the station's live stream, also in the background, with the
controls on the lock screen. It has links to the station's social media, and
settings for the stream quality and for playing on a cellular network. It is
in English, Spanish and Arabic. The tabs for the station's news and program
pages are hidden until the station has addresses for them that work.

This repository is a fork of
[voipworld/alfajrfm](https://github.com/voipworld/alfajrfm), whose
Objective-C app from 2013 this app replaces. The original app, its HTML5 web
players and its PHP push server are at the `baseline` tag.

## Contents

- `AlfajrFM/`: the app, views and startup only. One target for iOS, iPadOS
  and macOS.
- `AlfajrFMKit/`: local Swift package with everything that is not a view:
  the player, the stream choice, the settings and the tests.
- `AlfajrFM.xcodeproj`: the Xcode project. Release is its only configuration.
- `bin/`: the scripts below.
- `docs/Decisions.md`: what has been decided, and what is still open.

## Building

Xcode 27 is needed.

- `bin/build` builds the app for macOS and the iOS Simulator.
- `bin/test` runs the package's tests. `ALFAJR_LIVE=1 bin/test --filter
  playsTheLiveStream` also plays the real stream.
- `bin/release` writes the releases to the desktop: the notarized Mac build,
  a development-signed `.ipa` for iOS and iPadOS, and the `.ipa` and `.pkg`
  for App Store Connect. It uploads nothing.

## License

There is no license file for the repository. The app's texts, translations
and image come from the original app, which has other authors.

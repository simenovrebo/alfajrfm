# Alfajr FM

Radio player for the Alfajr FM radio station.

This repository is a fork of
[voipworld/alfajrfm](https://github.com/voipworld/alfajrfm). The original
Objective-C app from 2013 is being rewritten in SwiftUI as one app for iOS,
iPadOS and macOS. The state before the rewrite is the `baseline` tag, and
`docs/Decisions.md` says what has been decided and how far the rewrite has
come.

## Contents

- `AlfajrFM/`: the SwiftUI app, views and startup only. One target for iOS,
  iPadOS and macOS, version 26.0 and later.
- `AlfajrFMKit/`: local Swift package with everything that is not a view,
  and the tests.
- `AlfajrFM.xcodeproj`: the Xcode project. Release is its only configuration.
- `bin/`: `bin/build` builds the app for macOS and the iOS Simulator,
  `bin/test` runs the package's tests, `bin/release` makes the notarized Mac
  build.
- `docs/`: documentation.
- `iOS/`: the original iOS app, written in Objective-C in 2013 for iOS 6.1.
  It is removed when the rewrite is complete.
- `web/HTML5MobilePlayer/`: HTML5 player for mobile browsers.
- `web/HTML5MobilePlayer.old/`: the earlier HTML5 player.
- `web/PushServer/`: PHP server that sends push notifications to the app.

## Third-party code

Parts of this repository were written by others and keep their own licenses:

- `iOS/libs/`: LiveCrashReporter, MWFeedParser and Reachability.
- `iOS/InAppSettingsKit/`: InAppSettingsKit.
- `web/HTML5MobilePlayer/js/`: jPlayer and Popcorn.
- `web/HTML5MobilePlayer.old/`: That Radio Player by Romain Dillet, MIT. See
  its `README.md`.
- `web/PushServer/`: APNS by Benjamin Ortuzar Seconde, LGPL v3. See `COPYING`
  and `AUTHORS` in that folder.

## License

There is no license file for the repository as a whole, because the code has
several authors. The third-party parts are covered by their own licenses.

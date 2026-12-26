# Alfajr FM

Radio player for the Alfajr FM radio station: an iOS app and two HTML5 web
players, plus a PHP server for push notifications.

This repository is a fork of
[voipworld/alfajrfm](https://github.com/voipworld/alfajrfm).

## Status

This is an archive. The code has not been maintained since April 2014 and is
kept as it was. It is not expected to build with current tools, and the stream
and site addresses in the code may no longer work.

## Contents

- `iOS/`: the iOS app, written in Objective-C in 2013. It targets iOS 6.1.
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

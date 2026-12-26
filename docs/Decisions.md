# Decisions

What has been decided for the SwiftUI rewrite, and how far it has come. The
original Objective-C app is the `baseline` tag.

## The rewrite

The app is rewritten in SwiftUI as one target for iOS, iPadOS and macOS,
version 26.0 and later, following the Xcode template in `MAPPESTRUKTUR.md`.

| Step | Content | State |
|---|---|---|
| 1 | Skeleton: project, app folder, package, `bin/`, CI | Done |
| 2 | Core in `AlfajrFMKit`: streams, quality, stream choice from network and settings, player, network monitoring | Done |
| 3 | Player screen: play, pause, stop, share, title from the stream, background audio, lock screen controls, the Al Aqsa text | Done |
| 4 | Settings: quality, use cellular, always low quality on cellular | Done |
| 5 | News, Program, Social and About | Done |
| 6 | Languages (English, Spanish, Arabic), icon, launch screen | Done |
| 7 | Remove `iOS/` and `web/`, final documentation | Done |

## Decided

- **Streams:** both come from `live.atyaf.co` over HTTPS. High quality is
  the 128 kbit/s MP3 stream, low quality the 96 kbit/s AAC stream. The old
  `s2.voscast.com` address is not used: its port now serves another station.
- **Settings:** the defaults are the original app's: high quality, cellular
  allowed, low quality on cellular.
- **Cellular not allowed:** the player stops the audio and says why. The
  original app only showed a warning and kept playing, because its stop call
  was commented out.
- **Title:** the player reads the title from the stream's metadata, but the
  `live.atyaf.co` streams send none as of 2026-12-26 (no `icy-metaint`), so
  it stays empty until the server sends one.
- **Live test:** `ALFAJR_LIVE=1 bin/test --filter playsTheLiveStream` plays
  the real stream. Without the variable the test is skipped, so the ordinary
  tests and CI need no network.
- **News and Program:** the two tabs are hidden, as decided on 2026-12-26,
  until the station has addresses that work. The old ones
  (`radio.alresalah.ps/m/` and `www.alfajrfm.com`) do not answer, a tab that
  only shows an error helps no one, and Apple's review rejects features that
  do not work. The views (`NewsView`, `ProgramView`, `WebPageView`) and the
  addresses in `StationLink` are kept: to bring the tabs back, give
  `StationLink` the new addresses and add the two `Tab`s in `RootView`.
- **Web pages:** News and Program use SwiftUI's own `WebView`. The old pages
  are plain HTTP, so `Info.plist` allows that in web views only
  (`NSAllowsArbitraryLoadsInWebContent`). A page that cannot be loaded gives
  a message and a Try Again button.
- **Tabs:** Home, Social and More, the same on both platforms. More holds
  About, and on iOS also Settings.
- **Social:** the Twitter and Facebook links open in the browser, not in web
  views inside the app.
- **Al Aqsa text:** the player screen shows it under the image, in all three
  languages. The original app had the label but emptied it at startup. The
  English text is spelled "coming".
- **Cellular settings:** shown on iOS only, since a Mac has no cellular
  network. The original "Use 3G" is worded "Use cellular network".
- **Where the settings are:** on iOS under the More tab, as in the original
  app. On the Mac in the app menu (Settings…), and there is no More tab.
- **Saving:** a change takes effect at once, also while the radio plays, and
  is saved for the next launch.
- **Lock screen:** the title and the play controls are shown there. There is
  no artwork, because that needs UIKit or AppKit, which the package does not
  import.
- **Start:** the app starts playing once, at launch. The original app started
  again every time its home screen appeared, also after the listener had
  stopped it.
- **Before the network is known:** the player waits for the first network
  value before it plays, so that it never starts on cellular for a listener
  who has turned cellular off.
- **Icon and launch screen:** the icon is made from `Alaqsa.jpg`, scaled up
  from 612 to 1024 pixels, and the launch screen on iOS shows `Alaqsa.jpg`
  centred at half its size.
- **Languages:** English, Spanish and Arabic, in `Localizable.xcstrings`,
  written by hand (`xcodebuild` does not fill the catalog). The Spanish and
  Arabic texts are the original app's where it had them. The texts that are
  new in this app were translated in the rewrite and have not been read by
  a native speaker.
- **About in Arabic:** the original app's Arabic About text named another
  station's contact details (Radio Alresalah in Gaza). The new About screen
  shows the same details in every language and translates only the labels.
- **Right-to-left:** the layout mirrors in Arabic, except the playback
  controls, which keep their order.
- **Name:** the app is called AlfajrFM, without a space, in the App Store and
  under its icon. The station is called Alfajr FM, with a space, and that is
  what the status line, the lock screen and the About screen say.
- **Mac window:** a new window is 480 by 680 points, upright like the phone
  screen, and cannot be made smaller than 380 by 440. On every platform the
  image shrinks in a low window, so that the text and the controls stay in
  view.
- **Bundle identifier:** `no.simenovrebo.alfajrfm`, signed automatically.
- **macOS:** the app is sandboxed, with outgoing network access only.
- **Concurrency:** Swift 6 language mode in the app and the package, with no
  default actor isolation in either.
- **Mac release:** `bin/release` builds from nothing, signs with the
  Developer ID certificate, notarizes and staples, and writes
  `~/Desktop/AlfajrFM-‹version›-macOS.zip`. It uses the notarytool keychain
  profile that NativeSyntax made, since a profile is about the Apple ID and
  the team and not the app. `--skip-notarization` leaves Apple out.
- **iOS and iPadOS release:** the same script archives the app for devices
  and writes a development-signed `~/Desktop/AlfajrFM-‹version›-iOS.ipa`,
  which installs on the devices registered in the team. An `.ipa` cannot be
  notarized: that is for Mac apps. Xcode signs it with the team's wildcard
  development profile.
- **App Store Connect:** the app is registered there, for iOS and macOS,
  as AlfajrFM. `bin/release` also writes the two files App Store Connect
  takes, an `.ipa` and a `.pkg` signed for distribution, with the build
  number in their names. The script uploads nothing: the files are uploaded
  by hand, with Transporter, and are then in TestFlight. Before each upload,
  `CURRENT_PROJECT_VERSION` in the Xcode project is raised by one.
- **Encryption:** `Info.plist` says the app uses no encryption that needs an
  export declaration (it only uses the system's HTTPS).
- **CI:** Forgejo Actions on `git.kodd.no` only. See `CLAUDE.md`.
- **License:** none for the repository as a whole, as the code has several
  authors.
- **`iOS/` and `web/`:** the original app, the HTML5 players and the PHP push
  server were removed on 2026-12-26. They remain at the `baseline` tag.

## Accessibility

The app is made for blind listeners, so it must work with VoiceOver alone.

- **Labels:** every control has a spoken label, in all three languages. The
  playback buttons show only icons but are read as Play, Pause, Stop and
  Share, as in the original app.
- **Magic Tap:** on iOS, VoiceOver's two-finger double tap starts and pauses
  the radio from any tab. On the Mac the media keys do the same.
- **Silence is announced:** when the radio cannot play (no network, cellular
  not allowed, the stream failed), VoiceOver says why, whichever tab is
  open. The original app showed an alert for this, which VoiceOver read; the
  status line alone would be seen but not heard.
- **Large text:** the player screen scrolls when the text is too large to
  fit, and was looked at with the largest accessibility size.
- **About:** each row is one stop, read as label and value together, and the
  phone number is read digit by digit.
- **The image** is hidden from VoiceOver: it says nothing the text does not.
- **Start:** the radio starts at launch, so a listener need not find the
  play button first.

## Not checked

These need a device or a person, and were not checked during the rewrite:

- VoiceOver itself: the labels, Magic Tap, the announcements and the About
  rows were written from the documentation and built, but never heard.
- Background audio and the lock screen controls on a real iPhone.
- The stream changing when the network changes, and interruptions such as
  phone calls.
- The screens behind taps: Social, More, About and Settings (and News and
  Program, now hidden)
  were built and the app was run, but only the Home tab was looked at.
- The launch screen, which passes too quickly to capture.
- Installing the `.ipa` on a device.
- The new Spanish and Arabic texts, by a native speaker.

## Open

- Nothing has been uploaded to App Store Connect yet, so TestFlight is
  untried.

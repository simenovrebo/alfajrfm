# Alfajr FM

Only what differs from the shared rules is listed here.

## Accessibility

- The app is made for blind listeners. Everything must work with VoiceOver
  alone: every control has a spoken label, nothing is told by sight only, and
  the layout holds at the largest text sizes. `docs/Decisions.md` says what
  is in place.

## Structure

- This project follows the Xcode template in `MAPPESTRUKTUR.md`.
- The minimum version is 26.0 for iOS, iPadOS and macOS, as rule 7 in
  `MAPPESTRUKTUR.md` requires.
- `AlfajrFMKit/Sources/Playback/` is a folder the template does not name. It
  holds the player and the network monitor, which fit none of `Domain/`,
  `API/`, `Store/` and `Sync/`.
- The original Objective-C app for iOS 6.1, with its web players and push
  server, is at the `baseline` tag. Do not bring it back into the tree.

## Git

- The main branch is `master`.
- `origin` fetches from the primary Forgejo server and pushes to it, the
  secondary Forgejo server and GitHub, in that order, as the clone is set up
  (`git remote -v`).
- `github` is a separate remote for GitHub.
- There is no `upstream` remote.
- The GitHub repository is a public fork. Nothing that cannot be public goes
  into this repository.

## CI

- CI is Forgejo Actions and builds only on `git.kodd.no`. The secondary
  Forgejo server uses the same runners, so the job in
  `.forgejo/workflows/build.yml` is skipped there.

## No license

- There is no `LICENSE`: the code is not mine alone. This is the one
  deviation from the template.

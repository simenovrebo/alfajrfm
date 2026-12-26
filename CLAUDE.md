# Alfajr FM

Only what differs from the shared rules is listed here.

## Structure

- This project is an exception to the Xcode template in `MAPPESTRUKTUR.md`,
  as decided on 2026-12-26. Do not restructure it to match the template.
- The minimum version is iOS 6.1. As part of that exception, this line takes
  precedence over rule 7 in `MAPPESTRUKTUR.md`.

## Git

- The main branch is `master`.
- `origin` fetches from the primary Forgejo server and pushes to it, the
  secondary Forgejo server and GitHub, in that order, as the clone is set up
  (`git remote -v`).
- `github` is a separate remote for GitHub.
- There is no `upstream` remote.
- The GitHub repository is a public fork. Nothing that cannot be public goes
  into this repository.

## No CI and no license

- There is no CI.
- There is no `LICENSE`: the code is not mine alone.

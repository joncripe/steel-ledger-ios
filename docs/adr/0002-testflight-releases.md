# ADR 0002: TestFlight releases from CI

## Status

Accepted

## Context

App Store Connect only takes builds signed with an Apple distribution certificate and a matching provisioning profile. The build has to be signed on a GitHub runner, because there is no permanent Mac ([ADR 0001](0001-pipeline-before-features.md)). The repo is public, and so are its workflow artifacts.

There are two apps, dev and release, each with its own bundle ID.

## Decision

**Sign manually.** Both apps share one Apple Distribution certificate, and each has its own App Store Connect profile. They are secrets in the GitHub Environments `dev` and `release`, which only `main` can use. CI installs them in a temporary keychain and removes them after the job. Uploads use an App Store Connect API key with the App Manager role.

- Xcode's cloud-managed signing: needs Admin access, and an Admin key can also manage the team's users.
- fastlane match: adds a second encrypted store for the same files, and fastlane itself.

**Dev on merge, release by hand.** A merge to `main` uploads the dev app, unless only docs, workflows or other repo files changed. The release app is only uploaded by a manual run from `main`, which can also upload dev.

- Release on tags: the `release` environment would have to accept tags, which can point at commits outside `main`.
- Release on every merge: leaves no point at which to choose what is released.

**Distribute with TestFlight.**

- Ad hoc: every device ID has to be registered, and the build needs hosting.
- Development installs: need a Mac that a phone can be plugged into, and the [rented one](https://github.com/joncripe/steel-ledger-infra/blob/main/docs/adr/0003-mac-access-ec2.md) is in the cloud.

## Consequences

- A merge reaches a phone without a Mac.
- The API key can't create distribution certificates or users, but it does reach every app on the team.
- The certificate and profiles last about a year and are renewed by hand. Nothing in CI warns before they expire, only a calendar reminder.
- TestFlight builds expire after 90 days, so a quiet project needs a new build to keep the app usable.
- The signed app is kept as an artifact for 1 day, and any signed-in GitHub user can download it, so nothing else goes in the artifact. It holds no private keys, but the team ID can be read from it.
- Apple refuses a build number it has seen. The number is the workflow's run number and attempt, so reruns stay unique, but renaming `testflight.yml` starts the count again. The export has to be told to keep the number.
- `altool` can exit 0 after a rejection or without a verdict, so only a `VALID` status passes. Its output stays plain text, because the JSON can lose the reason when Apple's processing fails.

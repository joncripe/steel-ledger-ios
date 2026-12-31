# ADR 0001: iOS pipeline before iOS features

## Status

Accepted

## Context

The iOS features need the API and sign-in, which are built for the web client first. The iOS build needs neither.

iOS builds only run on macOS, and there is no permanent Mac for this project. A [rented one](https://github.com/joncripe/steel-ledger-infra/blob/main/docs/adr/0003-mac-access-ec2.md) has a 24-hour minimum. GitHub's macOS runners are free for public repos.

Signing, bundle IDs and Apple's upload rules can fail a release whatever the app does.

## Decision

Build the pipeline first, around a one-screen app: PR checks, then TestFlight builds. Features come after the web client's.

GitHub's runners do the routine builds. They are Intel for now, because GitHub ran short of Apple silicon runners in December 2026. A move to Apple silicon is planned (TSL-62). The rented Mac is only for work that needs Xcode or a simulator on screen.

## Consequences

- Signing and upload problems show up while the app is too small to be the cause.
- The first feature starts with working checks and a way onto a phone.
- Without a Mac, CI is the only way to compile a change, so feedback takes a full CI run.
- The pipeline needs upkeep before there are features: `.xcode-version` has to move when Apple raises its minimum or GitHub drops that Xcode from the runner.
- The workflows set `shell: bash` themselves, because that turns on `pipefail`. Without it, `xcbeautify` or `tee` can hide a failure.
- In `ci.yml`, `concurrency` belongs on the `check` job. On the workflow, a queued build is missing from the PR, and the pass from `ci-generic.yml` is enough to merge.
- In `ci.yml`, tests don't run in parallel, because parallel output leaves out the file and line of a failure.

# CLAUDE.md

## What this repo is

The iOS app for **The Steel Ledger**: SwiftUI, iPhone only, iOS 18 and later.

## Where the "why" lives

- Project scope, repo map and contracts: [`steel-ledger-infra/docs/scope.md`](https://github.com/joncripe/steel-ledger-infra/blob/main/docs/scope.md)
- iOS decisions: [`docs/adr`](./docs/adr)
- The rented Mac: [`steel-ledger-infra/docs/mac-setup.md`](https://github.com/joncripe/steel-ledger-infra/blob/main/docs/mac-setup.md)
- Checks, comments and folder rules: [`steel-ledger-infra/docs/deterministic-guardrails.md`](https://github.com/joncripe/steel-ledger-infra/blob/main/docs/deterministic-guardrails.md)
- Jira: project `TSL`, epic `TSL-4` (iOS App)

## Conventions

- Setup, checks, branches and commits: [CONTRIBUTING.md](./.github/CONTRIBUTING.md)
- Docs here cover this repo only. For another repo, link to the [contract](https://github.com/joncripe/steel-ledger-infra/blob/main/docs/scope.md#contracts) instead of describing its stack.
- Swift only builds on a Mac, so on Windows CI is the build. If `check` fails, run `gh pr checks`, then `gh run view <run id> --log-failed`.
- After changing a screen, look at it: [Seeing the app without a Mac](./.github/CONTRIBUTING.md#seeing-the-app-without-a-mac).
- The Xcode version is set only in `.xcode-version`. It also decides the `swift-format` version.
- Files added under `SteelLedger/` or `SteelLedgerTests/` join their target automatically. Don't list them in `project.pbxproj`.
- Each feature gets its own folder, `SteelLedger/Features/<Name>/`. No check stops features using each other's code, so watch for it.
- `Info.plist` is generated. Its values are build settings in the project file.
- Tests use XCTest, so CI can show the file and line of a failure on the PR.
- Public repo: never commit certificates, provisioning profiles, keys or a team ID. PR checks run unsigned and get no signing secrets.
- Merging to `main` uploads the dev app to TestFlight, and the release app is a manual run ([ADR 0002](./docs/adr/0002-testflight-releases.md)). Signing secrets live only in the `dev` and `release` GitHub Environments.

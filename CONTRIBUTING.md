# Contributing

## Local setup

Building needs a Mac with the Xcode version in `.xcode-version`. Without one, open a PR and let CI build it. To rent a Mac, see [mac-setup.md](https://github.com/joncripe/steel-ledger-infra/blob/main/docs/mac-setup.md).

Open `SteelLedger.xcodeproj`, pick a scheme and run it in a simulator:

| Scheme | App name | Bundle ID |
| --- | --- | --- |
| `Dev` | Steel Ledger Dev | `app.steelledger.ios.dev` |
| `Release` | Steel Ledger | `app.steelledger.ios` |

Both can be installed side by side. Tests run from `Dev`.

## Checks

```
xcrun swift-format lint --strict --recursive .
xcodebuild test -project SteelLedger.xcodeproj -scheme Dev -destination 'platform=iOS Simulator,name=iPhone 17' CODE_SIGNING_ALLOWED=NO
```

To fix formatting:

```
xcrun swift-format format --in-place --recursive .
```

CI runs the same checks on every PR and marks failures on the changed files.

## Branch naming

One branch per Jira ticket, named after the key (e.g. `TSL-56`). Small changes with no ticket use `type/short-description`, e.g. `fix/broken-link`.

## Commits

One squashed commit per ticket: `TSL-123 Past-tense summary`. Small changes with no ticket get a past-tense title only.

## Pull requests

- Fill out the PR template.
- `main` is protected, and CI must pass before merging.
- New architecturally significant decision? Add an ADR to [`docs/adr`](docs/adr), don't only describe it in a PR.

## Review

Solo for now: self-review before merge.

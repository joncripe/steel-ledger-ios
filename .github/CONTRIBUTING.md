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
swiftlint lint --strict
xcodebuild test -project SteelLedger.xcodeproj -scheme Dev -destination 'platform=iOS Simulator,name=iPhone 17' CODE_SIGNING_ALLOWED=NO
```

To fix formatting:

```
xcrun swift-format format --in-place --recursive .
```

CI runs the same checks on every PR that touches the app and marks failures on the changed files. PRs that only change docs, workflows or other repo files skip the build.

## Branch naming

One branch per Jira ticket, named after the key (e.g. `TSL-56`). Small changes with no ticket use `type/short-description`, e.g. `fix/broken-link`.

## Commits

Past-tense title, no body. Work on a ticket starts with its key: `TSL-123 Past-tense summary`. Split a PR into one commit per logical change.

## Pull requests

- Fill out the PR template.
- `main` is protected, and CI must pass before merging.
- New architecturally significant decision? Add an ADR to [`docs/adr`](../docs/adr), don't only describe it in a PR.

## Releasing

- **Dev:** merging to `main` uploads Steel Ledger Dev to TestFlight, unless only docs, workflows or other repo files changed. To upload it without a merge, use Actions > TestFlight > Run workflow on `main` and pick `dev`.
- **Release:** the same manual run with `release` picked uploads Steel Ledger.
- **Failed upload:** open the run and pick Re-run failed jobs. It reuses the signed build, which is kept for 1 day. After that, pick Re-run all jobs, on the newest run only and within 30 days.
- **Failed after `UPLOAD SUCCEEDED`:** Apple has the build and won't take the same build number twice. Check App Store Connect first. If the build isn't usable, fix the cause and upload a new one.

CI sets the build number.

## Renewing signing files

The certificate and both profiles expire yearly. Replace all three together, then update `DIST_CERT_P12`, `DIST_CERT_PASSWORD` and `PROVISIONING_PROFILE` in both the `dev` and `release` environments. The files are stored as base64, and each environment has its own profile.

Without a Mac, make the signing request and `.p12` in Git Bash. macOS can refuse the `.p12` without the last three flags:

```
openssl genrsa -out dist.key 2048
MSYS_NO_PATHCONV=1 openssl req -new -key dist.key -out dist.csr -subj "/CN=Steel Ledger Distribution"
openssl x509 -inform DER -in distribution.cer -out distribution.pem
openssl pkcs12 -export -inkey dist.key -in distribution.pem -out dist.p12 -certpbe PBE-SHA1-3DES -keypbe PBE-SHA1-3DES -macalg sha1
```

## Review

Solo for now: self-review before merge. [CODEOWNERS](CODEOWNERS) requests review automatically once a second contributor joins.

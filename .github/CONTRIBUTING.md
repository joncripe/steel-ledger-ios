# Contributing

## Local setup

Building needs a Mac with the Xcode version in `.xcode-version`. Without one, open a PR and let CI build it. To rent a Mac, see [mac-setup.md](https://github.com/joncripe/steel-ledger-infra/blob/main/docs/mac-setup.md).

Open `SteelLedger.xcodeproj`, pick a scheme and run it in a simulator:

| Scheme | App name | Bundle ID |
| --- | --- | --- |
| `Dev` | Steel Ledger Dev | `app.steelledger.ios.dev` |
| `Release` | Steel Ledger | `app.steelledger.ios` |

Both can be installed side by side. Tests run from `Dev`.

## Seeing the app without a Mac

Every PR that changes the app gets screenshots of it, merged with `main`. Open the PR's Screenshots run from its checks and go to Summary, which links to a download for each iPhone. They take 15 to 20 minutes and aren't needed to merge.

To see a commit without a PR, push it, then run this from the repo root in PowerShell. It needs the [GitHub CLI](https://cli.github.com), signed in.

```powershell
powershell -ExecutionPolicy Bypass -File .github/scripts/screenshots.ps1
```

It runs the current commit on GitHub, which also takes 15 to 20 minutes. For another one, add `-Ref` with a branch, tag or full commit SHA. The results land in `screenshots/<run id>/`, which git ignores. You can also start it from Actions > Screenshots > Run workflow.

Either way, you get a small and a large iPhone, each with screenshots at the default and largest text sizes, the build log and the app log. GitHub keeps them for 7 days.

## Branch naming

One branch per Jira ticket, named after the key (e.g. `TSL-56`). Small changes with no ticket use `type/short-description`, e.g. `fix/broken-link`.

## Commits

Ticket work is one commit with the key and a brief title: `TSL-123 Brief title`. Anything else gets a past-tense title and one commit per logical change. No body on either.

## Pull requests

- Before pushing from a Mac, run `xcrun swift-format format --in-place --recursive .` and `swiftlint lint --strict`. CI runs these checks and the tests. PRs that only change `.md` files, `.claude/`, `.github/`, `.gitignore`, `CODEOWNERS` or `LICENSE` skip the build, except when they change `ci.yml`. For those, `ci-generic.yml` reports the `check` that merging needs, so keep its paths the opposite of the ones in `ci.yml`. Only `ci.yml` itself is in both. `screenshots.yml` skips the same files, but runs when it changes itself instead of `ci.yml`.
- `ci-generic.yml` also lints the workflows, and the length and new comments of the scripts in `.github/scripts/`.
- Fill out the PR template.
- Start the description with "In this PR I:" and a short list. `pebble / check` looks at that, the branch name, the commit titles and the comments in Terraform, Python and YAML files. Before pushing, run `npx "github:mostlybirds/pebble#d7642baa3a7bf4d3fb253dbff7d24a8943812b0e" rules`, which checks all but the description and needs Node.js 24 or newer. Keep its commit the same as the one in `pebble.yml`.
- `main` is protected, and CI must pass before merging.
- New architecturally significant decision? Add an ADR to [`docs/adr`](../docs/adr), don't only describe it in a PR.

## Releasing

- **Dev:** merging to `main` uploads Steel Ledger Dev to TestFlight, unless only docs, workflows or other repo files changed. To upload it without a merge, use Actions > TestFlight > Run workflow on `main` and pick `dev`.
- **Release:** the same manual run with `release` picked uploads Steel Ledger.
- **Failed upload:** open the run and pick Re-run failed jobs. It reuses the signed build, which is kept for 1 day. After that, pick Re-run all jobs, on the newest run only and within 30 days.
- **Failed after `UPLOAD SUCCEEDED`:** Apple has the build and won't take the same build number twice. Check App Store Connect first. If the build isn't usable, fix the cause and upload a new one.
- **Notes not set:** the run still passes, with a warning. Once no other TestFlight run is waiting, open it and rerun only the `notes` job. A rerun can replace a waiting run of the same app, and Re-run all jobs would upload another build.

Each app uploads one run at a time, and a newer run replaces one still waiting.

CI sets the build number, and fills in "What to Test" with the PRs merged since the last upload of the same app. Keep PR titles readable.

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

# steel-ledger-ios

[![CI](https://github.com/joncripe/steel-ledger-ios/actions/workflows/ci.yml/badge.svg)](https://github.com/joncripe/steel-ledger-ios/actions/workflows/ci.yml)
[![TestFlight](https://github.com/joncripe/steel-ledger-ios/actions/workflows/testflight.yml/badge.svg?branch=main)](https://github.com/joncripe/steel-ledger-ios/actions/workflows/testflight.yml)

The iOS app for The Steel Ledger, where squires beseech their liege lords for arms and armor.

**Stack:** SwiftUI · XCTest · swift-format · GitHub Actions · TestFlight

- [Run it locally](CONTRIBUTING.md#local-setup)
- [What the project is and how the repos fit together](https://github.com/joncripe/steel-ledger-infra/blob/main/docs/scope.md)
- [Architecture diagram](https://github.com/joncripe/steel-ledger-infra#the-plan)
- [Decisions](docs/adr/)

## How changes ship

PR → checks → merge to main → dev app on TestFlight → click to ship the release app

PR checks: `swift-format` · `build` · `XCTest`

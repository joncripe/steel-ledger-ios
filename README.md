# steel-ledger-ios

[![CI](https://github.com/joncripe/steel-ledger-ios/actions/workflows/ci.yml/badge.svg)](https://github.com/joncripe/steel-ledger-ios/actions/workflows/ci.yml)
[![TestFlight](https://github.com/joncripe/steel-ledger-ios/actions/workflows/testflight.yml/badge.svg?branch=main)](https://github.com/joncripe/steel-ledger-ios/actions/workflows/testflight.yml)
[![Build health](https://github.com/joncripe/steel-ledger-ios/actions/workflows/build-health.yml/badge.svg?branch=main)](https://github.com/joncripe/steel-ledger-ios/actions/workflows/build-health.yml)

The iOS app for The Steel Ledger, where squires beseech their liege lords for arms and armor.

**Stack:** SwiftUI · XCTest · swift-format · GitHub Actions · TestFlight

- [Run it locally](.github/CONTRIBUTING.md#local-setup)
- [What the project is and how the repos fit together](https://github.com/joncripe/steel-ledger-infra/blob/main/docs/scope.md)
- [Full architecture diagram](https://github.com/joncripe/steel-ledger-infra#the-plan)
- [Decisions](docs/adr/)

## The plan

```mermaid
graph LR
    TF[TestFlight] -->|installs| App[iOS app<br/>SwiftUI]
    App -->|REST| API[Steel Ledger API]
```

Built so far: a one-screen app and the pipeline that ships it to TestFlight. The API connection and features come later.

## How changes ship

PR → checks → merge to main → dev app on TestFlight → click to ship the release app

PR checks: `swift-format` · `SwiftLint` · `build` · `XCTest`

## Built with AI

I build this with Claude Code as a coding assistant. I make the design decisions, review the changes, and own the result. The reasoning is in the [decision records](docs/adr/).

# steel-ledger-ios

<img src=".github/crest.svg" alt="The Steel Ledger crest" align="right" width="110">

[![CI](https://img.shields.io/github/actions/workflow/status/joncripe/steel-ledger-ios/ci.yml?label=CI&labelColor=434f5e)](https://github.com/joncripe/steel-ledger-ios/actions/workflows/ci.yml)
[![TestFlight](https://img.shields.io/github/actions/workflow/status/joncripe/steel-ledger-ios/testflight.yml?branch=main&label=TestFlight&labelColor=434f5e)](https://github.com/joncripe/steel-ledger-ios/actions/workflows/testflight.yml)
[![Build health](https://img.shields.io/github/actions/workflow/status/joncripe/steel-ledger-ios/build-health.yml?branch=main&label=Build%20health&labelColor=434f5e)](https://github.com/joncripe/steel-ledger-ios/actions/workflows/build-health.yml)

The iOS app for The Steel Ledger, where squires beseech their liege lords for arms and armor.

**Stack:** SwiftUI · XCTest · swift-format · GitHub Actions · TestFlight

- [Run it locally](.github/CONTRIBUTING.md#local-setup)
- [What the project is and how the repos fit together](https://github.com/joncripe/steel-ledger-infra/blob/main/docs/scope.md)
- [Full architecture diagram](https://github.com/joncripe/steel-ledger-infra#the-plan)
- [Decisions](docs/adr/)
- [Metrics](https://joncripe.github.io/steel-ledger-ios/)

## The plan

```mermaid
graph LR
    TF[TestFlight] -->|installs| App[iOS app<br/>SwiftUI]
    App -->|REST| API[Steel Ledger API]

    classDef ios fill:#f05138,stroke:#c9a24b,stroke-width:2px,color:#2b1d0e
    classDef api fill:#238636,stroke:#c9a24b,stroke-width:2px,color:#fff
    classDef other fill:#f1e3c0,stroke:#8a6a35,stroke-width:2px,color:#2b1d0e
    class TF other
    class App ios
    class API api
    linkStyle default stroke:#a67c33,stroke-width:2px
```

Built so far: a one-screen app and the pipeline that ships it to TestFlight. The API connection and features come later.

## How changes ship

PR → checks → merge to main → dev app on TestFlight → click to ship the release app

PR checks: `swift-format` · `SwiftLint` · `build` · `XCTest`

## Watching it grow

<img src=".github/screenshot.png" alt="The app's first screen on an iPhone: a Hello there GIF above the title The Steel Ledger" align="left" hspace="12" width="110">

**Now:** every PR that changes the app gets [screenshots](.github/CONTRIBUTING.md#seeing-the-app-without-a-mac) on a small and a large iPhone, at the default and largest text sizes.

**Next:** a time-lapse. Each merge that changes how the app looks will save one frame, and they'll play in order here.

Until then, this is the first screen.

<br clear="left">

## Built with AI

I build this with Claude Code as a coding assistant. I make the design decisions, review the changes, and own the result. The reasoning is in the [decision records](docs/adr/).

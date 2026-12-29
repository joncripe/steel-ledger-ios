# ADR 0003: Build health report

## Status

Accepted

## Context

CI is the only way to compile a change ([ADR 0001](0001-pipeline-before-features.md)), so a slow or unreliable pipeline slows all work on the app. GitHub's [Actions metrics](https://docs.github.com/en/actions/concepts/metrics) show this, but someone has to go and look.

## Decision

A weekly workflow reads the last 30 runs of the PR checks and of TestFlight, leaving out PRs that skipped the build, and reports:

- **Pass rate**, without cancelled runs, because a newer push usually replaced them.
- **Typical time**, the median of the runs that passed, including waiting for a runner and for Apple.

It fails, and turns the README badge red, when the last 3 runs failed or the last 5 passing runs took twice as long as the ones before them. The first PR checks took 7 to 13 minutes with almost no change to the app, so a lower limit would flag normal variation.

**No Swift package caching yet**, because the app has no packages.

## Consequences

- Three failed pushes to one PR can set off the flag.
- Runs that hit their time limit are missed, because GitHub marks them as cancelled.
- GitHub turns off scheduled workflows in a public repo after 60 days without activity.

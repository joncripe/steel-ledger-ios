# ADR 0004: TestFlight release notes from merged PRs

## Status

Accepted

## Decision

A `notes` job after `upload` fills in "What to Test". Being separate, it can fail or be rerun without touching the upload.

It lists the merge commits since the last passing run for the same app, because each one holds its PR's title. A small Node script sends the list to Apple. Node can sign Apple's token without extra packages or a key file.

- GitHub's generated notes: only compare tags, need a token that can write to the repo, and can't be sent to Apple by GitHub.
- fastlane: a large dependency for two requests.

## Consequences

- Squashed or rebased PRs aren't listed. This repo uses merge commits.
- Changing the workflow's `run-name` makes the next list start from the first commit.
- Apple doesn't document its limits. The script keeps to 4,000 bytes without emoji or `<`, close to what [fastlane](https://github.com/fastlane/fastlane/blob/master/pilot/lib/pilot/build_manager.rb) does.

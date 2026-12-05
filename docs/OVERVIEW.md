# videoUploader-amplify - Overview

Repo owner: ajMobileConsulting (Lou, Digital Done 4 You). Last updated 2026-12-05 by Claude.

## Status

Reference. Last commit 2025-10-19 ("add cheerio to main node modules"). A commit note says next was "understand how to mutate data".

Lou (2026-12-04) asked to keep old and practice repos, not archive them: "some projects we can finish and polish together for iOS review when needed". If this one is picked up, the same iOS standards as the active apps apply (tests, zero warnings, HIG, App Review rules).

## What it is

AWS Amplify React + Vite starter extended with GraphQL functions (getPage, listPages) and an iOS app that calls the GraphQL endpoint.

| Question | Answer |
|---|---|
| Who it's for | Lou, learning AWS Amplify + GraphQL (October 2025). |
| Why it exists | Productivity / learning. |
| Tech | React, Vite, TypeScript, AWS Amplify Gen 2, Swift/SwiftUI. |
| Services / data | AWS Amplify, Cognito, AppSync, DynamoDB, S3 (names only). AWS app state unknown. |
| Where it runs live | Unknown (AWS Amplify app state not checked). |

## File map

| Path | What |
|---|---|
| `src/` | React web app |
| `amplify/` | Backend: auth, data, storage, functions |
| `amplify.yml` | Amplify build settings |
| `videoUploader-amplify/` | iOS app |
| `package.json` | `dev`, `build`, `lint`, `preview` scripts |

## More

- [ROADMAP.md](ROADMAP.md) - what is next (no active work)

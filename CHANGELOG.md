# Changelog

All notable changes per release. Versions follow [semver](https://semver.org).

## v0.13.4, 2026-12-17

- Regenerated the generated code (2 files changed, 111 insertions(+), 111 deletions(-)).
- `TradingDemoApiPosition`: removed.
- `TradingRealApiPosition`: added.

## v0.13.3, 2026-12-16

- Regenerated from eToro spec version v1.466.0.
- WebSocket: `ws/etorows.gen.go` changes by one line, the source header, which now names v1.466.0. No exported API changes.

## v0.13.2, 2026-12-15

- Regenerated from eToro spec version v1.465.1.
- WebSocket: `ws/etorows.gen.go` changes by one line, the source header, which now names v1.465.1. No exported API changes.

## v0.13.1, 2026-12-11

- Regenerated from eToro spec version v1.461.0.
- WebSocket: `ws/etorows.gen.go` changes by one line, the source header, which now names v1.461.0. No exported API changes.
- Go toolchain: `go.mod` now requires Go 1.26.12 instead of 1.26.11. The bump clears govulncheck findings in the standard library `net/http` package. `Dockerfile.dev` pins the `golang:1.26.12-trixie` image and the setup reference in the agent skill names the new version.

## v0.13.0, 2026-12-10

- REST: `ProblemDetails.AdditionalProperties` is now `map[string]json.RawMessage` instead of `map[string]interface{}`. `ProblemDetails.Get` now returns `json.RawMessage` and `ProblemDetails.Set` now takes `json.RawMessage` as the value. Callers that read or write extra properties must decode or encode the raw JSON themselves.
- Generation: new `scripts/type-open-properties.sh` runs from `gen.go` after the spec download. It sets `json.RawMessage` as the value type for every schema with `additionalProperties: {}`. Only `ProblemDetails` matches today. This clears the semgrep rule `go-unsafe-deserialization-interface`.

## v0.12.0, 2026-12-09

- Regenerated from eToro spec version v1.459.0.
- REST: `TradingRealApiPosition` is removed. The `Positions` fields in `PortfolioResponse` now use the new `TradingDemoApiPosition` type, which has the same fields, so code that names the old type must switch.
- WebSocket: `ws/etorows.gen.go` changes by one line, the source header, which now names v1.459.0. No exported API changes.

## v0.11.2, 2026-12-08

- Regenerated from eToro spec version v1.456.0.
- WebSocket: `ws/etorows.gen.go` changes by one line, the source header, which now names v1.456.0. No exported API changes.

## v0.11.1, 2026-12-07

- Regenerated from eToro spec version v1.454.0.
- WebSocket: `ws/etorows.gen.go` changes by one line, the source header, which now names v1.454.0. No exported API changes.

## v0.11.0, 2026-12-04

- Regenerated from eToro spec version v1.441.0.
- REST: removed the price candle endpoints `GetPriceCandles` and `GetPriceCandleCoverage`, with their `WithResponse` variants, `GetPriceCandlesParams`, `PriceCandle`, `PriceCandlesPage`, `PriceCandleCoverage` and `IntervalCoverage`. Callers must drop them.
- REST: removed the stockback endpoints `GetStockbackPayments` and `GetStockbackPromoStatus`, with `StockbackPayment`, `StockbackPaymentsPage` and `StockbackPromoStatus`.
- REST: removed the strategy prompt endpoints `ListStrategyPrompts` and `GetStrategyPrompt`, with `StrategyPrompt`, `StrategyPromptCatalog` and `StrategyPromptSummary`.
- REST: removed `GetClosedPositionEventsHistory`, `GetKeydataByApplication`, and their params, response, request and parse types, including `ClosedPositionEventsHistoryItem`, `ClosedPositionEventsHistoryPage` and `BetaTestKeydataResponse`.
- REST: removed the shared types `CursorPagination`, `PaginationSchema`, `PaginationSchema2`, `DataApiError` and `TimeWindow`. Added `Pagination`.
- REST: `TradingDemoApiPosition` is replaced by `TradingRealApiPosition`. Fields typed `*[]TradingDemoApiPosition` now use `*[]TradingRealApiPosition`, so callers must update the type name.
- WebSocket: `ws/etorows.gen.go` changes by one line, the source header, which now names v1.441.0. No exported API changes.

## v0.10.0, 2026-12-02

- Regenerated from eToro spec version v1.435.0.
- REST: removed `IsTestAccount`, `OptIn` and `Blocked` from `GetUserInfoPeopleSearchParams`. Callers that set them must drop them.
- REST: added the filters `GainMin`, `RiskScoreMin`, `RiskScoreMax`, `CopiersMin`, `CopiersMax`, `WinRatioMin`, `ProfitableMonthsPctMin` and `TradesMin` to `GetUserInfoPeopleSearchParams`.
- REST: the items in `GetUserInfoPeopleSearchResponse.JSON200` lost fields such as `ActiveWeeks`, `AumTierV2`, `Blocked`, `BonusOnly`, `CopyBlock`, `Country`, `CustomerId`, `IsBronze`, `IsTestAccount`, `Tags`, `Velocity` and `Verified`. Callers that read them must change.
- REST: the doc comment for `PopularInvestor` on `GetUserInfoPeopleSearchParams` now says true returns only Popular Investors and false leaves them out.
- WebSocket: `ws/etorows.gen.go` changes by one line, the source header, which now names v1.435.0. No exported API changes.

## v0.9.0, 2026-12-01

- Regenerated from eToro spec version v1.433.0.
- REST: `MeResponse.DateOfBirth` changes from `string` to `*string` and `MeResponse.Gender` changes from `int` to `*int`. Both are now omitted when the user has no value on record, so callers must handle nil. The doc comment for `DateOfBirth` now gives the format yyyy-MM-dd.
- WebSocket: `ws/etorows.gen.go` changes by one line, the source header, which now names v1.433.0. No exported API changes.

## v0.8.3, 2026-11-30

- Regenerated from eToro spec version v1.429.0.
- REST: the doc comments for `GetAggregatedPortfolio`, `PostAggregatedPortfolio`, `GetTradingInfoPortfolio`, `GetTradingInfoTradeDemoHistory` and `GetTradingInfoTradeHistory` now mention the matching `/real/` and `/demo/` route aliases. No code or signature changes.
- WebSocket: `ws/etorows.gen.go` changes by one line, the source header, which now names v1.429.0. No exported API changes.

## v0.8.2, 2026-11-27

- Regenerated from eToro spec version v1.427.0.
- WebSocket: `ws/etorows.gen.go` changes by one line, the source header, which now names v1.427.0. No exported API changes.

## v0.8.1, 2026-11-26

- Regenerated from eToro spec version v1.424.0.
- WebSocket: `ws/etorows.gen.go` changes by one line, the source header, which now names v1.424.0. No exported API changes.

## v0.8.0, 2026-11-25

- Regenerated from eToro spec version v1.422.0.
- REST: you can now identify the investor by username. Added `ParentUsername` to `CopyTradingEligibilityRequest`, `CopyTradingRegisterRequest`, `CopyTradingCloseRequest`, `CloseCopyTradingParams` and `CloseCopyTradingDemoParams`. Added `ParentCID` to the close request and both close params types.
- REST: `CopyTradingCloseRequest.MirrorID`, `CloseCopyTradingParams.MirrorID` and `CloseCopyTradingDemoParams.MirrorID` change from `int32` to `*int32`. Close requests must send exactly one of `MirrorID`, `ParentCID` or `ParentUsername`.
- REST: `CopyTradingEligibilityRequest.ParentCID` changes from `int32` to `*int32`. Send either `ParentCID` or `ParentUsername`.
- REST: the eligibility, register and close responses (real, demo and the POST close variants) now have a `JSON404` field and a `GetJSON404` method holding a `CopyTradingErrorResponse`.
- WebSocket: `ws/etorows.gen.go` changes by one line, the source header, which now names v1.422.0. No exported API changes.

## v0.7.0, 2026-11-23

- Regenerated from eToro spec version v1.419.0.
- REST: `TradingRealApiPosition` is removed. The `positions` fields in `PortfolioResponse` now use the new `TradingDemoApiPosition` type, which has the same fields, so code that names the old type must switch.
- REST: the doc comments for `ParentCID` in `CopyTradingEligibilityRequest` and `CopyTradingRegisterRequest` now say the investor can be a user or a Smart Portfolio.
- WebSocket: `ws/etorows.gen.go` changes by one line, the source header, which now names v1.419.0. No exported API changes.

## v0.6.5, 2026-11-17

- Regenerated the generated code (2 files changed, 135 insertions(+), 129 deletions(-)).
- `CopyTradingRegisterRequest.ParentCID`: changed from int32 to *int32.
- `TradingDemoApiPosition`: removed.
- `CopyTradingRegisterRequest.MirrorID`: added.
- `CopyTradingRegisterRequest.MirrorSLPercentage`: added.
- `TradingRealApiPosition`: added.

## v0.6.4, 2026-11-16

- Regenerated from eToro spec version v1.416.0.
- WebSocket: `ws/etorows.gen.go` changes by one line, the source header, which now names v1.416.0. No exported API changes.

## v0.6.3, 2026-11-12

- Regenerated from eToro spec version v1.415.0.
- WebSocket: `ws/etorows.gen.go` changes by one line, the source header, which now names v1.415.0. No exported API changes.
- The pinned Go toolchain moves to 1.26.11 in `go.mod` and `Dockerfile.dev`, which fixes the govulncheck finding GO-2026-6859 in `net/http`. The agent skill setup notes name the same version.

## v0.6.2, 2026-11-06

- Regenerated from eToro spec version v1.413.0.
- REST: `CreateApplicationsResponse` has a new field `JSON409` and a new method `GetJSON409`. `ParseCreateApplicationsResponse` fills `JSON409` for a 409 JSON response.
- REST: the doc comments for `GetScopes` now say that scopes reserved for partner applications are not listed, and that create and update reject them with `400`.
- WebSocket: `ws/etorows.gen.go` changes by one line, the source header, which now names v1.413.0. No exported API changes.

## v0.6.1, 2026-11-05

- Regenerated from eToro spec version v1.410.0.
- WebSocket: `ws/etorows.gen.go` changes by one line, the source header, which now names v1.410.0. No exported API changes.

## v0.6.0, 2026-11-04

- Regenerated from eToro spec version v1.408.0.
- REST: added `GetStockbackPayments`, `GetStrategyPrompt` and `ListStrategyPrompts` on `Client`, and `GetStockbackPaymentsWithResponse`, `GetStrategyPromptWithResponse` and `ListStrategyPromptsWithResponse` on `ClientWithResponses`. They come with request builders, response parsers, params and response header types such as `GetStockbackPaymentsParams` and `GetStockbackPaymentsResponse`.
- REST: added the types `StockbackPayment`, `StockbackPaymentsPage`, `StrategyPrompt`, `StrategyPromptCatalog` and `StrategyPromptSummary`.
- REST: added the same six methods to `ClientInterface` and `ClientWithResponsesInterface`, so code that implements or mocks these interfaces must add them.
- REST: `TradingRealApiPosition` is removed. The `positions` fields now use the new `TradingDemoApiPosition` type, which has the same fields, so code that names the old type must switch.
- WebSocket: `ConnectionAuthenticateAddressTemplate`, `ConnectionSubscribeAddressTemplate` and `ConnectionUnsubscribeAddressTemplate` are removed. Code that uses them must switch to the new `ConnectionAddressTemplate`, which has the value "/ws".
- WebSocket: the source header names v1.408.0, and the doc comment for the candle subscription now says it requires a prior successful `Authenticate`. `OperationResponse` moved within the generated file.
- `scripts/match-wire-types.sh` now sets each operation's action from its messages. eToro's new spec words operations from the server's side, and without this step the client lost its `Authenticate`, `Subscribe` and `Unsubscribe` requests.

## v0.5.0, 2026-10-29

- Regenerated from eToro spec version v1.402.0.
- REST: the social and feed endpoints are removed. Migration: stop calling these, the spec no longer has them.
- REST: removed the posts methods on `Client` and `ClientWithResponses`, including `PostPosts`, `GetPostsByPostId`, `PutPostsByPostId`, `DeletePostsByPostId`, `GetPostsByPostIdComments`, `PostPostsByPostIdComments`, and the like, follow, pin, save, share, poll vote and reply methods, each with its `WithBody` and `WithResponse` variants.
- REST: removed the feed methods `GetFeedsFollowing`, `GetFeedsForYou`, `GetFeedsNews`, `GetFeedsSaved`, `GetFeedsMarketsByMarketId`, `GetFeedsUsersByUserId` and `GetFeedsUsersByUserIdPinned`, and `PostAttachmentsWithBody`.
- REST: removed the same methods from `ClientInterface` and `ClientWithResponsesInterface`, so code that implements or mocks these interfaces must drop them.
- REST: removed the types `Attachment`, `Attachments`, `Discussion`, `DiscussionCreateRequest`, `DiscussionUpdateRequest`, `DiscussionsResponse`, `Emotion`, `Market`, `SharesResponse`, `User`, `TradingDemoApiPosition` and `TradingRealAdminApiOrder`, with their enum types and constants such as `MarketAssetType*`, `UserRoles*` and `EmotionType*`.
- REST: added `Order` and `TradingRealApiPosition`.
- WebSocket: `ws/etorows.gen.go` changes by one line, the spec version string.

## v0.4.2, 2026-10-28

- Updated Semgrep in the development image to 1.182.1 and refreshed its locked dependencies. certifi 2026.10.23 drops the emSign root CAs whose intermediate keys were compromised (GHSA-6q48-6c7w-9gw2).
- Dependabot no longer opens pull requests for `mcp` or the OpenTelemetry packages in `requirements-semgrep.txt`. Semgrep pins their versions itself, so bumping one of them on its own cannot install.
- Updated kin-openapi, which the code generator uses, from 0.142.0 to 0.149.0. The newer version fixes several panics on malformed specs reported in GitHub security advisories.
- The security scan merges its two gitleaks runs into one SARIF run. GitHub code scanning rejects a report with two runs from the same tool, so no scan results had been uploaded.

## v0.4.1, 2026-10-27

- The development image is based on Debian (`golang:1.26.10-trixie`) instead of Alpine. Alpine keeps only the latest build of each package, so the exact pins broke the image build whenever a package was updated. System packages now come from the snapshot.debian.org date the base image was built from, which keeps them fixed for a given base image digest. jq 1.8.2, shellcheck 0.11.0 and shfmt 3.13.1 keep their versions, and Semgrep runs in its own virtual environment.

## v0.4.0, 2026-10-23

- Regenerated from eToro spec version v1.400.0.
- WebSocket: `ConnectionAddressTemplate` is removed. Code that uses it must switch to the new per-operation constants.
- WebSocket: added `ConnectionAuthenticateAddressTemplate`, `ConnectionSubscribeAddressTemplate` and `ConnectionUnsubscribeAddressTemplate`. Each has the value "/ws".
- The WebSocket source header names v1.400.0. `OperationResponse` and its `OperationResponseOperation` values moved within the generated file, and the message name constants `MessageAuthenticateRequest` and `MessageOperationResponse` changed order. Their values are the same.

## v0.3.0, 2026-10-22

- Regenerated from eToro spec version v1.399.0.
- REST: `TradingRealApiPosition` is removed. The `positions` fields now use the new `TradingDemoApiPosition` type, which has the same fields, so code that names the old type must switch.
- Generated doc comments in the REST and WebSocket clients now spell the brand "etoro" instead of "eToro". The WebSocket source header names v1.399.0.

## v0.2.0, 2026-10-21

- Regenerated from eToro spec version v1.398.0.
- REST: `TradingDemoApiPosition` is removed. The `positions` fields now use the new `TradingRealApiPosition` type, so code that names the old type must switch.
- REST: `EquityDetailsData` has new fields `Invested`, `OpenOrdersValue`, `OpenPositionsCount`, `PositionsValue` and `RealizedPNL`.
- WebSocket: `InstrumentCandlesAddress` and `InstrumentRatesAddress` are removed.
- WebSocket: `InstrumentCandlesAddressTemplate`, `InstrumentRatesAddressTemplate` and `PrivatePortfolioAddressTemplate` now have the value "/ws" instead of "candle:{instrumentId}", "instrument:{instrumentId}" and "private".
- The pinned Go toolchain moves to 1.26.10 in `go.mod` and `Dockerfile.dev`, which fixes the govulncheck finding GO-2026-6809 in `crypto/x509`. The agent skill setup notes name the same version.

## v0.1.5, 2026-10-17

- Documentation only. The agent skill explains how to look up every endpoint, parameter and model with `go doc` or on pkg.go.dev, and declares its license.
- The skill no longer lists the API credentials under OpenClaw's `requires.env`, which kept OpenClaw from loading it until they were set. It requires only `go`; the credentials are still documented as what your program reads.
- The README points to the full API reference, and the examples in the README and the skill were checked against the current code.

## v0.1.4, 2026-10-17

- Documentation only. The README and `AGENTS.md` describe the daily regeneration workflow: what it checks, how it fixes failing checks, how it picks the next version and which paths a fix may not touch.

## v0.1.3, 2026-10-16

- Added the `go-etoro` agent skill. The README's new Agent integrations section has the install commands for Claude Code, Codex and ClawHub, and the README now says the clients are unofficial.

## v0.1.2, 2026-10-16

- The WebSocket client is generated with gen-asyncapi v0.2.3.

## v0.1.1, 2026-10-16

- The REST client is now package `etoro` at the module root (`github.com/psyb0t/go-etoro`). The WebSocket client is package `etorows` at `github.com/psyb0t/go-etoro/ws`.

## v0.1.0, 2026-10-15

- Added `etororest`, a REST client generated with oapi-codegen from eToro's OpenAPI document (spec version v1.395.0).
- Added `etorows`, a WebSocket client generated with gen-asyncapi from eToro's AsyncAPI document: typed requests, a `Handler` per push and update type, strict decoding, and a gorilla/websocket transport through `gorillaws.Dial`. Rate values are strings, as eToro sends them.
- `make generate` downloads the current specs from the eToro API portal and regenerates both packages. The specs are not committed.

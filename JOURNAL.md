# Journal

Append-only. One dated entry per repo change; a changed mind is a new entry marking the old one superseded.

## 2026-11-24 — design doc for the Flutter port

Wrote `docs/superpowers/specs/2026-11-24-mymind-flutter-design.md` from the canonical Next.js spec, the Redwood schema, and lessons mined from the 13 prototypes on GitHub and disk. Picked a local-first Flutter app on the owner's Riverpod/Drift/go_router stack. No product code, nothing pushed.

## 2026-11-24 — builder-check resolutions

Resolved all seven reviewer questions in the design doc: direct tab type with host refinement, archive/trash as Library filters, post-insert enrichment, rollback only on write failure, fixed tag vocabulary, source fields scoped to URL saves, and budgets as unmeasured targets. No product code, nothing pushed.

## 2026-11-24 — implementation plan

Wrote `docs/superpowers/plans/2026-11-24-mymind-flutter.md` with ten TDD tasks and started `DOCS.md` as the ledger. Made one centralized token source an explicit global constraint per owner direction, and fixed a tile-key mismatch found in self-review. No product code, nothing pushed.

## 2026-11-24 — task 1 tokens

Scaffolded Flutter 3.41.3 with the owner's Riverpod/Drift/go_router dependency set and added `lib/core/design/tokens.dart` plus `themes.dart` as the single design source. Token test failed before implementation and passes after; analyzer clean. Local commit only on `feat/mymind-flutter`, nothing pushed.

## 2026-11-24 — task 2 domain core

Added the immutable Freezed `Card`, enums, `filterCards`, `isVisible`, and `withEnrichment` with no Flutter imports. Three domain tests failed before implementation and pass after. Local commit only, nothing pushed.

## 2026-11-24 — task 3 local enricher

Added `Enricher`, `LocalEnricher`, and the host-to-type table with a fixed tag vocabulary and 200-character summary. Both tests failed before implementation and pass after. Local commit only, nothing pushed.

## 2026-11-24 — task 4 data layer

Added the Drift `Cards` table as `CardRow`, `AppDatabase`, `DriftCardsRepository` and a test-only `FakeCardsRepository`. The row/data class name collision was resolved by `@DataClassName`; the repository test failed before implementation and passes after. Local commit only, nothing pushed.

## 2026-11-24 — task 5 visual mock

Built `docs/mocks/2026-11-24-mymind-flutter/mock.html` with the three mobile screens, captured `shot.png` from headless Chrome, and recorded the token-source decision in `design.md`. Visual review is queued for the owner; no Flutter UI code written yet. Local commit only, nothing pushed.

## 2026-11-25 — task 6 app shell

Wired `MymindApp`, go_router routes `/` and `/card/:id`, Riverpod providers, persisted theme mode, and SQLite database bootstrap. The router test failed before implementation and passes after; analyzer clean. Committed the Flutter platform scaffold from Task 1's `flutter create` and removed the obsolete counter test. Local commit only, nothing pushed.

## 2026-11-25 — task 7 masonry tile

Added `CardTile` and `MasonryGrid` with a centralized media aspect and hairline token. Unknown types render generically and a failed enrichment shows Retry without a spinner. Both tile tests failed before implementation and pass after. Local commit only, nothing pushed.

## 2026-11-25 — task 8 library screen

Replaced the shell placeholder with the real Library: count, theme toggle, tag menu, search, type/archive/trash chips, masonry grid, and save FAB. Added an honest minimal save sheet so the FAB performs a real insert with enrichment and a visible failure state. Screen tests failed before implementation and pass after; full suite green. Local commit only, nothing pushed.

## 2026-11-25 — task 9 save controller

Extracted `SaveController` with optimistic insert, enrichment after insert, rollback on write failure, and a visible failed stage when only enrichment throws. Three tests failed before implementation and pass after; full suite green. Local commit only, nothing pushed.

## 2026-11-25 — task 10 card detail

Replaced the shell placeholder with the detail screen: hero box, title and note editors that stamp their edit timestamps, tags, conditional source link, Retry, archive/restore, trash/restore, and permanent delete. Both tests failed before implementation and pass after; 18 tests and the analyzer green. Local commit only, nothing pushed.

## 2026-11-25 — review fix: future card type

Whole-branch review found that `intEnum<CardType>()` throws on an out-of-range persisted index, breaking the unknown-type anti-goal. Added `CardTypeConverter` with an `unknown` fallback and a raw-SQL regression test that failed before the fix and passes after. Local commit only, nothing pushed.

## 2026-11-25 — review fix: save failure visibility

Guarded the rollback delete and the sheet's save call so a write failure always returns `failed` and shows `Could not save` instead of leaving a ghost card with a stuck spinner. Two new regression tests failed before the fix and pass after. Local commit only, nothing pushed.

## 2026-11-25 — review fix: detail edit feedback

Detail title and note writes are now awaited; a failure shows `Could not save` and restores the previous title and note instead of presenting an edit that will vanish on restart. The regression test failed before the fix and passes after. Local commit only, nothing pushed.

## 2026-11-25 — visual gate approval recorded

Owner approved `docs/mocks/2026-11-24-mymind-flutter/shot.png` in the same turn that authorized finishing the plan. Recorded the yes in the spec status and the board; the captured mock is the accepted reference for the shipped screens. Nothing pushed.

## 2026-11-25 — simulator fidelity pass

Ran the app on iOS simulators (iPhone 16 light, iPhone 17 Pro Max dark) and compared against the approved mock. Added a `Save` tooltip and circular FAB, a semantic label on cards, and neutral action buttons on detail so the accent marks state only. Screenshots in `docs/screenshots/2026-11-25/`; full suite and analyzer green. Nothing pushed.

## 2026-11-25 — final verification

A fresh review found four Important findings: out-of-range persisted type crashed the feed, rollback could hide a ghost card, detail edits failed silently, and the mock's owner yes was not recorded. Each is fixed with a failing-then-passing test or a committed record. Final `flutter test` 22/22 and `flutter analyze` clean; simulator screenshots prove light, dark, save, and detail surfaces. All ten plan tasks and final checks ticked. Committed the CocoaPods-generated iOS project changes and `Podfile.lock` from the simulator run; ignored `.flowdeck/` scratch. Stopping for owner review; nothing pushed.
2026-11-27 — desktop sync: local work pushed to remote; tip verified against remote ref

# MyMind Flutter — design

Date: 2026-11-24
Status: approved 2026-11-25

Owner approved `docs/mocks/2026-11-24-mymind-flutter/shot.png` in the reply that
authorized finishing Tasks 6–10. No mock changes were requested; this status
records that yes against the captured screenshot.

## Intent and why

Build the fully Flutter MyMind: an anti-tool visual knowledge manager. Save a URL,
image, or note; enrich it locally; browse it in a masonry grid with no folders and no
list view. This is a new app in an empty repo, not a port of prototype code.

The 13 earlier attempts proved the product and scattered the lessons. The canonical
Next.js app is the reference for behavior; Redwood proved that frontends must not own
DB logic; the Swift and Haxe attempts proved that performance budgets and a headless
core need to be designed in, not bolted on. This app is the Flutter answer to that
same thesis, runnable without any backend so it can be verified on this machine.

## Goals

- Local-first: all cards live in on-device SQLite behind a repository seam.
- Immutable domain core with no Flutter or I/O imports.
- Masonry library with honest empty, loading, and error states.
- Save flow for note, URL, and image with optimistic insert and rollback.
- Local deterministic enrichment: tags and summary from the saved body, no network.
- Search over title, body, and tags; filters by type and tag.
- Card detail with note and title edits, archive/restore, trash, permanent delete.
- Light and dark theme using the canonical web palette and accent.
- Tests for the pure core and for the three primary screens.

## Non-goals (this pass)

- Remote API sync, auth, or multi-device conflict resolution.
- Real AI enrichment (GLM, DSPy, embeddings, vector search).
- Native share extension, Android share intent, URL scraper.
- Graph view, serendipity mode, smart spaces.
- Web and desktop targets.

## Anti-goals — what makes this a failure even if it compiles

- Folders, tree navigation, or any list view of cards.
- A spinner with no stage or a fake success state.
- Re-enrichment overwriting a title or note the user edited.
- Unknown card types crashing the feed.
- Reporting a performance number as passed when it was not measured.

## Constraints

- Flutter 3.41.3 / Dart 3.11.1, installed and verified on this machine.
- Match the owner's standing Flutter stack from `~/Desktop/breakdex-flutter`:
  Riverpod, Drift + `sqlite3_flutter_libs`, go_router, Freezed, `lib/core/*` and
  `lib/features/*` split.
- Touch targets at least 44px; no hover-dependent affordances.
- Budgets, borrowed from the canonical spec: first paint <100ms, optimistic save
  <200ms, grid layout <100ms. These are targets until measured.
- One centralized design system: `lib/core/design/tokens.dart` is the only place
  colours, spacing, radii, and type scale are defined. Feature widgets import it; no
  hardcoded colour or spacing literals in feature code. This is the Flutter counterpart
  of the canonical `packages/config` one-token-source rule.
- Token values from `apps/web/lib/design-tokens.ts`: Riso Orange `#FF6B4A`,
  light background `#F7F6F3`, dark background `#0B1020`. Monochrome carries the UI;
  colour marks state only.
- Mocks live at `docs/mocks/2026-11-24-mymind-flutter/` and are reviewed before
  production UI code is written.
- `JOURNAL.md` is append-only; each repo change gets a dated entry.

## Approaches considered

1. **Self-contained local-first app** — pure core, Drift repository, no backend.
   Runnable and testable here; an API adapter stays as a future seam. **Picked.**
2. **Thin client of `mymind-api`** — less Flutter code, but cannot be verified without
   the Bun/SurrealDB service, and it repeats every prototype's client-side rewrite
   risk. Rejected for this pass.
3. **Full parity port** — enrichment, spaces, graph, serendipity and share extension.
   Too large to land as one verifiable increment.

Pick: 1. It is the only option that produces a working, observable app now, and it
does not close the door on 2 or 3 later.

## Decisions about the how

These are my calls, not owner decisions:

- **Layering.** `lib/core/domain` (immutable Card, Tag, Source, Space and pure folds),
  `lib/core/data` (Drift tables + repository), `lib/core/enrichment` (pure local
  enricher + stage state machine), `lib/app` (router, theme, providers), and
  `lib/features/{library,save,detail,search,settings}`.
- **Enrichment.** A `LocalEnricher` parses the URL host, derives a title when absent,
  and produces tags from deterministic keyword rules. Its result is honest about
  being local. An `ApiEnricher` adapter is an unused seam, not a stub wired into UI.
- **Enrichment state.** `pending → done` or `pending → failed`, with sub-stages
  `parsing → classifying → finalizing`. Failure stays failed; it never presents as
  "still working". A one-tap retry is available on the card.
- **User edits win.** `titleEditedAt` and `noteUpdatedAt` timestamps block
  enrichment from overwriting those fields, carried from the frozen Laravel attempt.
- **Masonry.** A staggered grid with stable keys and reserved media boxes (aspect
  ratio from width/height), so a rebuild does not reshuffle cards or jump the
  scroll offset. This addresses the Haxe attempt's CSS-columns reflow finding.
- **Images.** `cached_network_image` for remote URLs, with a local file path for
  picked images. Offscreen tiles are not decoded eagerly.
- **Theme.** Material 3 with the canonical accent tokens; theme mode persisted
  locally. Light and dark both verified.
- **Mock first.** A static HTML mock of the three screens is reviewed before any
  Flutter UI is written, per the house design contract.

## Builder check resolutions

A reviewer raised seven questions before planning. None needs an owner answer; these are the calls:

1. **Type assignment** — the save tab sets the initial type (note/image/website). The
   local enricher may refine a URL save by host: `youtube.com` → video, `x.com` and
   `instagram.com` → social, `letterboxd.com` → movie, `goodreads.com` → book. Unknown
   hosts stay website. No other inference in this pass.
2. **Archive and trash** — Library filter chips extend with Archive and Trash. "All"
   excludes both. Archive and restore are reversible; trash keeps a deleted timestamp;
   permanent delete removes the row. No new screen.
3. **Enrichment timing** — after the optimistic insert. The card appears immediately
   with stage `pending`; enrichment runs asynchronously. The Save sheet shows only a
   `saving…` state, never enrichment stages.
4. **Rollback** — only on a Drift write failure. An enrichment `failed` stage keeps the
   card visible with a one-tap retry; it is not a save failure.
5. **Tag and summary rules** — tags are lowercase tokens from a fixed vocabulary
   (`read`, `design`, `code`, `video`, `image`, `note`, `work`, `idea`, `inspiration`),
   matched against title and body; unmatched saves get `untagged`. Summary is the first
   200 characters of the body, never generated content.
6. **Source fields** — `sourceKind` is `manual | web-share | image-pick`; `sourceUrl` is
   set only for URL saves. The detail link renders only when `sourceUrl` exists.
7. **Budgets** — targets only, no benchmark harness in this pass. No timing number will
   be reported as passed without a measured command.

## Data model

```
Card {
  id, type, title, body, url, imagePath,
  tags: List<String>,
  summary, sourceKind, sourceUrl,
  createdAt, updatedAt,
  enrichedAt?, enrichmentStage, enrichmentError?,
  titleEditedAt?, noteUpdatedAt?,
  archivedAt?, deletedAt?
}

CardType = article | image | note | product | book | video
         | audio | social | movie | website | unknown
```

Unknown or future types render as a generic card; they never break the feed.
Archive and delete are timestamps, not removal, so restore is possible.

## Target-first wireframe — mobile 390x844

```
Library                     Save sheet                  Detail
┌──────────────────────┐    ┌──────────────────────┐    ┌──────────────────────┐
│ mymind        42  ⚙  │    │ Save             ✕    │    │ ←      archive   ⋮   │
│ [ search…          ]  │    │ URL  Note  Image     │    │   [ hero media ]     │
│ all article image tag│    │ [ paste here      ]  │    │ Title                │
├──────────────────────┤    │ tags: design, read   │    │ summary text…        │
│ ┌──────┐ ┌──────┐    │    │ saving…              │    │ #design #read        │
│ │image │ │note  │    │    │        [ Save ]      │    │ source.domain ↗      │
│ │ tall │ ├──────┤    │    └──────────────────────┘    │ note (editable)      │
│ ├──────┤ │link  │    │                                └──────────────────────┘
│ │quote │ │      │    │
│ └──────┘ └──────┘    │     (+) FAB
└──────────────────────┘
```

Navigation: single-stack. Library → Detail → Save as a modal sheet. Search and
filters are part of Library, not separate screens in this pass.

## Lessons carried from the prototypes

- No DB or query logic in clients; the repository is the only data seam
  (`fasthtml-mymind-clone-web/README.md`).
- Unknown type falls back to a generic card
  (`haxe-mymind-clone-cross-platform/openspec/specs/core-domain/spec.md`).
- No silent spinner; show real sub-stages (`haxe` mind-feed spec).
- Faithful media or typographic text, never `og:image` fluff
  (`redwood-mymind-clone-web/openspec/changes/revive-redwood-product/proposal.md`).
- Step feedback on every mutation with honest settling
  (`mymind-showcase/docs/ux-step-contract.md`).
- Never overwrite a user-edited field; a terminal `failed` is not "fetching"
  (`laravel-mymind-clone-web/openspec/specs/enrichment-progress-visibility/spec.md`).
- Reserve the image box from width/height to stop layout shift (Haxe 120fps pass).
- "Not measured" is never reported as passed (Haxe feed-120fps pass).

## What is left to the builder

- Resolve exact package versions at implementation time with `flutter pub get`.
- Choose the masonry dependency after a docs check; keep the stable-key contract.
- Decide whether Spaces and search history need persisted models when that feature
  is added; the `Space` model seam exists now, no screen does.
- Fill the mock with real sample cards drawn from the canonical demo data.
- Run the builder check on this document before handing it back for approval.

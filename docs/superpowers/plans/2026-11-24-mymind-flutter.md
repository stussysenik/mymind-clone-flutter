# MyMind Flutter Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build a local-first Flutter MyMind with a centralized design system, masonry library, optimistic save, deterministic local enrichment, and honest card states.

**Architecture:** A pure immutable domain core with no Flutter or I/O imports; a Drift/SQLite repository behind an interface; a deterministic local enricher; and feature folders that read only from the centralized token file. Riverpod binds the layers; go_router handles Library ↔ Detail with Save as a modal sheet.

**Tech Stack:** Flutter 3.41.3 / Dart 3.11.1, Riverpod, Drift + sqlite3_flutter_libs, go_router, Freezed, cached_network_image, image_picker, url_launcher, uuid, shared_preferences.

**Spec:** `docs/superpowers/specs/2026-11-24-mymind-flutter-design.md`

## Context

The repo was empty at kickoff; Flutter 3.41.3 is installed. Mobile (iOS and Android) is
the target, so the wireframe and controls are mobile-first. This plan implements the
approved local-first design; the spec is the binding authority.

```mermaid
flowchart LR
    Save[Save sheet] --> Repo[Cards repository]
    Enrich[Local enricher] --> Repo
    Repo --> DB[(Drift SQLite)]
    Repo --> Grid[Library masonry]
    Repo --> Detail[Card detail]
```

## Global Constraints

- Flutter 3.41.3 / Dart 3.11.1; `environment: sdk: ^3.11.1`.
- One centralized design system: `lib/core/design/tokens.dart` is the only place colours, spacing, radii, and type scale are defined. No hardcoded colour or spacing literals in feature code.
- Token values, verbatim: accent `#FF6B4A`, accentHover `#E35332`, light background `#F7F6F3`, dark background `#0B1020`.
- Touch targets ≥44px. No hover-dependent affordances.
- Unknown card types render as a generic card and never crash the feed.
- No folders, no list view, no silent spinner, no fake success state.
- Enrichment is local and deterministic; no network calls anywhere in this pass.
- Commit format: `type(scope): three lowercase words`, no body. No push without owner authorization.
- Every repo change gets a dated entry in `JOURNAL.md` and a checkbox in `DOCS.md` `## Tasks`.

## Review Focus

These are the inputs the spec implies but no single task's happy path exercises. Each has a pinned test in its owning task.

- Unknown or future `type` in seeded data → generic card, feed still renders. Test in Task 2.
- Empty library and empty search result → honest empty states, not a blank grid. Test in Task 8.
- Drift write failure during save → rollback, no ghost card, visible error. Test in Task 9.
- Enrichment `failed` → card stays visible, spinner stops, one-tap retry. Test in Task 10.
- Re-enrichment after a user title/note edit → edited fields survive. Test in Task 2.

---

### Task 1: Scaffold and centralized tokens

**Files:**
- Create: `pubspec.yaml`, `analysis_options.yaml`, `lib/core/design/tokens.dart`, `lib/core/design/themes.dart`, `test/core/design/tokens_test.dart`

**Interfaces:**
- Produces: `AppTokens` constants (`accent`, `accentHover`, `lightBackground`, `darkBackground`, `gutter`, `radius`, `touchTarget`, `rowHeight`), `AppTheme.light` and `AppTheme.dark` as `ThemeData`.

- [ ] **Step 1: Scaffold the Flutter app in place**

Run: `flutter create --project-name mymind --platforms ios,android --no-pub .`
Expected: `lib/main.dart`, `pubspec.yaml`, `ios/`, `android/` created; existing `.git` and `docs/` untouched.

- [ ] **Step 2: Add dependencies**

Edit `pubspec.yaml`: `sdk: ^3.11.1`; dependencies `flutter_riverpod ^2.6.1`, `drift ^2.22.1`, `sqlite3_flutter_libs ^0.5.28`, `sqlite3 2.9.4`, `path_provider ^2.1.5`, `path ^1.9.1`, `go_router ^14.8.1`, `freezed_annotation ^3.1.0`, `cached_network_image ^3.4.1`, `image_picker ^1.1.2`, `url_launcher ^6.3.1`, `uuid ^4.5.1`, `shared_preferences ^2.5.3`. Dev: `drift_dev ^2.22.1`, `build_runner ^2.15.0`, `freezed ^3.2.5`, `flutter_lints ^6.0.0`.
Run: `flutter pub get`
Expected: resolves with no version conflict.

- [ ] **Step 3: Write the failing token test**

```dart
test('centralized tokens carry the canonical palette and touch target', () {
  expect(AppTokens.accent, const Color(0xFFFF6B4A));
  expect(AppTokens.lightBackground, const Color(0xFFF7F6F3));
  expect(AppTokens.darkBackground, const Color(0xFF0B1020));
  expect(AppTokens.touchTarget, greaterThanOrEqualTo(44));
});
```

- [ ] **Step 4: Run test to verify it fails**

Run: `flutter test test/core/design/tokens_test.dart`
Expected: FAIL — `AppTokens` undefined.

- [ ] **Step 5: Implement tokens and themes**

Create `lib/core/design/tokens.dart` with the constants only, and `lib/core/design/themes.dart` with `AppTheme.light`/`AppTheme.dark` built from those constants. No colour literal outside these two files.

- [ ] **Step 6: Run test and analyzer to verify**

Run: `flutter test test/core/design/tokens_test.dart && flutter analyze`
Expected: PASS, no analyzer issues.

- [ ] **Step 7: Commit**

`git add pubspec.yaml analysis_options.yaml lib/core/design test/core/design && git commit -m "feat(design): centralize app tokens"`

---

### Task 2: Immutable domain core

**Files:**
- Create: `lib/core/domain/card.dart`, `lib/core/domain/enrichment.dart`, `lib/core/domain/card_operations.dart`, `test/core/domain/card_operations_test.dart`

**Interfaces:**
- Produces: `CardType` (`article, image, note, product, book, video, audio, social, movie, website, unknown`), `SourceKind` (`manual, webShare, imagePick`), `EnrichmentStage` (`pending, parsing, classifying, finalizing, done, failed`), `LibraryFilter` (`all, article, image, note, social, video, book, movie, product, website, archive, trash`).
- Produces: `Card` Freezed model with fields `id, type, title, body, url, imagePath, tags, summary, sourceKind, sourceUrl, createdAt, updatedAt, enrichedAt, enrichmentStage, enrichmentError, titleEditedAt, noteUpdatedAt, archivedAt, deletedAt`.
- Produces: `EnrichmentResult(title, summary, tags, type)`; `filterCards(cards, {filter, tag, query})`; `withEnrichment(card, result)`; `isVisible(card)`.

- [ ] **Step 1: Write the failing domain tests**

```dart
test('unknown type still yields a visible generic card', () {
  final card = _card(type: CardType.unknown);
  expect(isVisible(card), isTrue);
  expect(filterCards([card], filter: LibraryFilter.all), [card]);
});

test('archived and trash cards are excluded from all', () {
  final archived = _card(archivedAt: DateTime(2026));
  final trashed = _card(deletedAt: DateTime(2026));
  expect(filterCards([archived, trashed], filter: LibraryFilter.all), isEmpty);
  expect(filterCards([archived], filter: LibraryFilter.archive), [archived]);
  expect(filterCards([trashed], filter: LibraryFilter.trash), [trashed]);
});

test('enrichment never overwrites user-edited title or note', () {
  final edited = _card(titleEditedAt: DateTime(2026), noteUpdatedAt: DateTime(2026));
  final next = withEnrichment(edited, const EnrichmentResult(
    title: 'Replacement', summary: 's', tags: ['read'], type: CardType.article));
  expect(next.title, edited.title);
  expect(next.body, edited.body);
  expect(next.tags, ['read']);
});
```

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/core/domain/card_operations_test.dart`
Expected: FAIL — domain library undefined.

- [ ] **Step 3: Implement the domain core**

Freezed `Card`; plain enums; pure functions in `card_operations.dart`. `filterCards` applies lifecycle first, then type/tag, then case-insensitive query over title/body/tags. No Flutter imports.

- [ ] **Step 4: Generate Freezed and verify**

Run: `dart run build_runner build --delete-conflicting-outputs && flutter test test/core/domain/card_operations_test.dart`
Expected: PASS.

- [ ] **Step 5: Commit**

`git add lib/core/domain test/core/domain && git commit -m "feat(domain): add immutable card core"`

---

### Task 3: Deterministic local enricher

**Files:**
- Create: `lib/core/enrichment/local_enricher.dart`, `test/core/enrichment/local_enricher_test.dart`

**Interfaces:**
- Consumes: `Card`, `EnrichmentResult`, `CardType` from Task 2.
- Produces: `abstract class Enricher { EnrichmentResult enrich(Card card); }`, `class LocalEnricher implements Enricher`, `CardType typeFromHost(String? url)`.

- [ ] **Step 1: Write the failing tests**

```dart
test('host table refines URL type', () {
  expect(typeFromHost('https://youtube.com/watch?v=x'), CardType.video);
  expect(typeFromHost('https://x.com/a/status/1'), CardType.social);
  expect(typeFromHost('https://unknown.example/a'), CardType.website);
  expect(typeFromHost(null), CardType.note);
});

test('tags come from the fixed vocabulary and summary is truncated', () {
  final card = _card(body: 'Design and code for reading notes');
  final result = LocalEnricher().enrich(card);
  expect(result.tags, containsAll(['design', 'code', 'read']));
  expect(result.summary.length, lessThanOrEqualTo(200));
});
```

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/core/enrichment/local_enricher_test.dart`
Expected: FAIL — `LocalEnricher` undefined.

- [ ] **Step 3: Implement the enricher**

Fixed vocabulary `read, design, code, video, image, note, work, idea, inspiration`; unmatched → `['untagged']`. Summary is first 200 characters of body. Host table from the design doc. No network.

- [ ] **Step 4: Run test to verify**

Run: `flutter test test/core/enrichment/local_enricher_test.dart`
Expected: PASS.

- [ ] **Step 5: Commit**

`git add lib/core/enrichment test/core/enrichment && git commit -m "feat(enrich): add local tag rules"`

---

### Task 4: Drift database and repository

**Files:**
- Create: `lib/core/data/app_database.dart`, `lib/core/data/cards_repository.dart`, `test/core/data/cards_repository_test.dart`, `test/support/fake_cards_repository.dart`

**Interfaces:**
- Consumes: `Card` from Task 2.
- Produces: `abstract class CardsRepository { Stream<List<Card>> watchCards(); Future<Card> insertCard(Card card); Future<void> updateCard(Card card); Future<void> deleteCard(String id); Future<void> seedDemo(List<Card> cards); }`, `class DriftCardsRepository implements CardsRepository`, `class FakeCardsRepository implements CardsRepository` for widget overrides.

- [ ] **Step 1: Write the failing repository test**

```dart
test('insert then watch returns the card; delete removes it', () async {
  final db = AppDatabase.forTesting(NativeDatabase.memory());
  final repo = DriftCardsRepository(db);
  final card = _card();
  await repo.insertCard(card);
  expect(await repo.watchCards().first, contains(card));
  await repo.deleteCard(card.id);
  expect(await repo.watchCards().first, isEmpty);
  await db.close();
});
```

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/core/data/cards_repository_test.dart`
Expected: FAIL — `AppDatabase` undefined.

- [ ] **Step 3: Implement tables and repository**

Drift `Cards` table with timestamp columns from the spec; map rows to/from `Card` in the repository only. `AppDatabase.forTesting(QueryExecutor executor)` accepts an in-memory executor.

- [ ] **Step 4: Generate and verify**

Run: `dart run build_runner build --delete-conflicting-outputs && flutter test test/core/data/cards_repository_test.dart`
Expected: PASS.

- [ ] **Step 5: Commit**

`git add lib/core/data test/core/data test/support && git commit -m "feat(data): add drift card repository"`

---

### Task 5: Three-screen mock (visual gate)

**Files:**
- Create: `docs/mocks/2026-11-24-mymind-flutter/mock.html`

**Interfaces:**
- Consumes: token values from the spec. Produces: a static three-panel mock for owner review. This is a throwaway artifact; `tokens.dart` stays authoritative.

- [ ] **Step 1: Build the static mock**

Three 390x844 panels side by side: Library with two-column masonry and filter chips, Save bottom sheet, Card Detail. Use CSS variables holding the canonical palette and an 8px gutter. No external fonts or images; use coloured blocks and text.

- [ ] **Step 2: Verify visually**

Open `docs/mocks/2026-11-24-mymind-flutter/mock.html` in a browser and capture `shot.png` into the same folder. Check: 44px save target, no list view, honest empty state shown as a note, one accent colour only.

- [ ] **Step 3: Get owner review**

Show the screenshot. Do not write Flutter UI code until the mock is accepted. If changes are requested, revise the HTML and re-show.

- [ ] **Step 4: Commit**

`git add docs/mocks/2026-11-24-mymind-flutter && git commit -m "docs(mock): add three screen mocks"`

---

### Task 6: App shell, providers, theme

**Files:**
- Create: `lib/main.dart`, `lib/app/app.dart`, `lib/app/router.dart`, `lib/app/providers.dart`, `test/app/router_test.dart`

**Interfaces:**
- Consumes: repository, enricher, tokens from Tasks 1, 3, 4.
- Produces: routes `/` and `/card/:id`; providers `cardsRepositoryProvider`, `enricherProvider`, `cardsStreamProvider`, `libraryFilterProvider`, `queryProvider`, `tagFilterProvider`, `themeModeProvider`; `MymindApp` widget.

- [ ] **Step 1: Write the failing router test**

```dart
testWidgets('tapping a card tile opens detail and back returns to library', (tester) async {
  // pump MymindApp with FakeCardsRepository override containing _card(id: '1')
  await tester.tap(find.byKey(const Key('card-tile-1')));
  await tester.pumpAndSettle();
  expect(find.byType(CardDetailScreen), findsOneWidget);
});
```

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/app/router_test.dart`
Expected: FAIL — `MymindApp` undefined.

- [ ] **Step 3: Implement shell**

`main.dart` calls `runApp(const ProviderScope(child: MymindApp()))`. Router uses go_router. Theme mode persisted with shared_preferences; toggled from Library header in Task 8.

- [ ] **Step 4: Run test to verify**

Run: `flutter test test/app/router_test.dart`
Expected: PASS.

- [ ] **Step 5: Commit**

`git add lib/main.dart lib/app test/app && git commit -m "feat(app): wire router and theme"`

---

### Task 7: Card tile and masonry grid

**Files:**
- Create: `lib/features/library/card_tile.dart`, `lib/features/library/masonry_grid.dart`, `test/features/library/card_tile_test.dart`

**Interfaces:**
- Consumes: `Card`, `AppTokens`.
- Produces: `CardTile({required Card card, required VoidCallback onTap, Key? key})`, `MasonryGrid({required List<Card> cards, required void Function(Card) onTap})`. Tile key is `Key('card-tile-${card.id}')`.

- [ ] **Step 1: Write the failing tile tests**

```dart
testWidgets('unknown type renders generic card without throwing', (tester) async {
  await tester.pumpWidget(_wrapped(_card(type: CardType.unknown)));
  expect(tester.takeException(), isNull);
  expect(find.byKey(const Key('card-tile-1')), findsOneWidget);
});

testWidgets('failed enrichment shows retry label not a spinner', (tester) async {
  await tester.pumpWidget(_wrapped(_card(enrichmentStage: EnrichmentStage.failed)));
  expect(find.text('Retry'), findsOneWidget);
});
```

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/features/library/card_tile_test.dart`
Expected: FAIL — `CardTile` undefined.

- [ ] **Step 3: Implement tile and grid**

Tile reserves a media box from stored aspect ratio, shows title, summary, tags, and a stage label. Grid places tiles into the shortest column with stable keys so rebuilds do not reshuffle.

- [ ] **Step 4: Run test to verify**

Run: `flutter test test/features/library/card_tile_test.dart`
Expected: PASS.

- [ ] **Step 5: Commit**

`git add lib/features/library test/features/library && git commit -m "feat(library): add card masonry tile"`

---

### Task 8: Library screen

**Files:**
- Create: `lib/features/library/library_screen.dart`, `test/features/library/library_screen_test.dart`

**Interfaces:**
- Consumes: all providers from Task 6, `MasonryGrid` from Task 7, `AppTheme` from Task 1.
- Produces: `LibraryScreen` widget with header (count + settings/theme toggle), search field, filter chips, FAB opening the save sheet.

- [ ] **Step 1: Write the failing screen tests**

```dart
testWidgets('empty library shows an honest empty state', (tester) async {
  await _pump(tester, cards: []);
  expect(find.text('Nothing saved yet'), findsOneWidget);
});

testWidgets('search with no matches shows a no-results state', (tester) async {
  await _pump(tester, cards: [_card(title: 'Design')]);
  await tester.enterText(find.byKey(const Key('search-field')), 'zzzz');
  await tester.pumpAndSettle();
  expect(find.text('No matches'), findsOneWidget);
});
```

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/features/library/library_screen_test.dart`
Expected: FAIL — `LibraryScreen` undefined.

- [ ] **Step 3: Implement the screen**

Header and search use `AppTokens`; chips cover `all`, types, Archive, Trash. FAB uses the Save sheet from Task 9. Theme toggle flips `themeModeProvider`.

- [ ] **Step 4: Run test to verify**

Run: `flutter test test/features/library/library_screen_test.dart`
Expected: PASS.

- [ ] **Step 5: Commit**

`git add lib/features/library test/features/library && git commit -m "feat(library): add library screen"`

---

### Task 9: Optimistic save sheet

**Files:**
- Create: `lib/features/save/save_sheet.dart`, `lib/features/save/save_controller.dart`, `test/features/save/save_sheet_test.dart`

**Interfaces:**
- Consumes: `CardsRepository`, `Enricher` from Tasks 3 and 4, `AppTokens`.
- Produces: `Future<void> showSaveSheet(BuildContext context)`, `enum SaveTab { url, note, image }`, `SaveController` with `Future<SaveOutcome> save({required SaveTab tab, required String value})`.

- [ ] **Step 1: Write the failing rollback test**

```dart
test('write failure rolls back the optimistic card and reports failure', () async {
  final repo = FakeCardsRepository(throwOnInsert: true);
  final controller = SaveController(repo: repo, enricher: LocalEnricher());
  final outcome = await controller.save(tab: SaveTab.note, value: 'hello');
  expect(outcome, SaveOutcome.failed);
  expect(await repo.watchCards().first, isEmpty);
});
```

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/features/save/save_sheet_test.dart`
Expected: FAIL — `SaveController` undefined.

- [ ] **Step 3: Implement controller and sheet**

Insert `pending` card optimistically; only a repository write failure triggers rollback. Enrichment runs after insert. Sheet shows `saving…`, never enrichment stages.

- [ ] **Step 4: Run test to verify**

Run: `flutter test test/features/save/save_sheet_test.dart`
Expected: PASS.

- [ ] **Step 5: Commit**

`git add lib/features/save test/features/save && git commit -m "feat(save): add optimistic save sheet"`

---

### Task 10: Card detail screen

**Files:**
- Create: `lib/features/detail/card_detail_screen.dart`, `test/features/detail/card_detail_screen_test.dart`

**Interfaces:**
- Consumes: `cardsStreamProvider`, `CardsRepository`, `Enricher`.
- Produces: `CardDetailScreen({required String cardId})`.

- [ ] **Step 1: Write the failing detail tests**

```dart
testWidgets('failed enrichment shows retry and no spinner', (tester) async {
  await _pump(tester, card: _card(enrichmentStage: EnrichmentStage.failed));
  expect(find.text('Retry'), findsOneWidget);
  expect(find.byType(CircularProgressIndicator), findsNothing);
});

testWidgets('editing title then retry keeps the edited title', (tester) async {
  await _pump(tester, card: _card(title: 'Mine'));
  await tester.enterText(find.byKey(const Key('detail-title')), 'Edited');
  await tester.tap(find.text('Retry'));
  await tester.pumpAndSettle();
  expect(find.text('Edited'), findsOneWidget);
});
```

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/features/detail/card_detail_screen_test.dart`
Expected: FAIL — `CardDetailScreen` undefined.

- [ ] **Step 3: Implement detail screen**

Hero media box, title and note editors that stamp `titleEditedAt`/`noteUpdatedAt`, tags, source link only when `sourceUrl` exists, archive/restore, trash, permanent delete, and retry that calls `withEnrichment`.

- [ ] **Step 4: Run test to verify**

Run: `flutter test test/features/detail/card_detail_screen_test.dart`
Expected: PASS.

- [ ] **Step 5: Commit**

`git add lib/features/detail test/features/detail && git commit -m "feat(detail): add card detail screen"`

---

## Final verification

- [x] Run `flutter test` — all tests pass (22 tests).
- [x] Run `flutter analyze` — no issues.
- [x] Run the app on a simulator and capture Library, Save, and Detail screenshots; compare against the approved mock (`docs/screenshots/2026-11-25/`).
- [x] Append a dated `JOURNAL.md` entry and tick all `DOCS.md` task boxes.
- [x] Stop here for owner review. No push, PR, or release without explicit authorization.

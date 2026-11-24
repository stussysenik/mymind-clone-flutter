import 'package:flutter/material.dart' hide Card;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mymind/app/providers.dart';
import 'package:mymind/core/domain/card.dart';
import 'package:mymind/core/domain/enrichment.dart';
import 'package:mymind/core/enrichment/local_enricher.dart';
import 'package:mymind/features/save/save_controller.dart';
import 'package:mymind/features/save/save_sheet.dart';

import '../../support/fake_cards_repository.dart';

class _SheetHost extends StatelessWidget {
  const _SheetHost();

  @override
  Widget build(BuildContext context) => Scaffold(
        body: Center(
          child: ElevatedButton(
            key: const Key('open-sheet'),
            onPressed: () => showSaveSheet(context),
            child: const Text('Open'),
          ),
        ),
      );
}

class _ThrowingEnricher implements Enricher {
  @override
  EnrichmentResult enrich(Card card) => throw StateError('enrich failed');
}

void main() {
  test('write failure rolls back the optimistic card and reports failure', () async {
    final repo = FakeCardsRepository(throwOnInsert: true);
    final controller = SaveController(repo: repo, enricher: LocalEnricher());

    final outcome = await controller.save(tab: SaveTab.note, value: 'hello');

    expect(outcome, SaveOutcome.failed);
    expect(await repo.watchCards().first, isEmpty);
  });

  test('successful save enriches the inserted card', () async {
    final repo = FakeCardsRepository();
    final controller = SaveController(repo: repo, enricher: LocalEnricher());

    final outcome = await controller.save(tab: SaveTab.note, value: 'design idea');

    expect(outcome, SaveOutcome.saved);
    final cards = await repo.watchCards().first;
    expect(cards, hasLength(1));
    expect(cards.first.tags, containsAll(['design', 'idea']));
    expect(cards.first.enrichmentStage, EnrichmentStage.done);
  });

  test('enrichment failure keeps the card visible with a failed stage', () async {
    final repo = FakeCardsRepository();
    final controller = SaveController(repo: repo, enricher: _ThrowingEnricher());

    final outcome = await controller.save(tab: SaveTab.note, value: 'hello');

    expect(outcome, SaveOutcome.saved);
    final cards = await repo.watchCards().first;
    expect(cards, hasLength(1));
    expect(cards.first.enrichmentStage, EnrichmentStage.failed);
  });

  test('rollback failure still reports failure instead of throwing', () async {
    final repo = FakeCardsRepository(throwOnUpdate: true, throwOnDelete: true);
    final controller = SaveController(repo: repo, enricher: LocalEnricher());

    final outcome = await controller.save(tab: SaveTab.note, value: 'hello');

    expect(outcome, SaveOutcome.failed);
  });

  testWidgets('save sheet shows an error when the write fails', (tester) async {
    await tester.pumpWidget(ProviderScope(
      overrides: [
        cardsRepositoryProvider.overrideWithValue(FakeCardsRepository(
          throwOnUpdate: true,
          throwOnDelete: true,
        )),
      ],
      child: const MaterialApp(home: _SheetHost()),
    ));
    await tester.tap(find.byKey(const Key('open-sheet')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('save-field')), 'hello');
    await tester.tap(find.byKey(const Key('save-submit')));
    await tester.pumpAndSettle();

    expect(find.text('Could not save'), findsOneWidget);
  });
}

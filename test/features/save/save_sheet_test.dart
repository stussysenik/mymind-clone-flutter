import 'package:flutter_test/flutter_test.dart';
import 'package:mymind/core/domain/card.dart';
import 'package:mymind/core/domain/enrichment.dart';
import 'package:mymind/core/enrichment/local_enricher.dart';
import 'package:mymind/features/save/save_controller.dart';

import '../../support/fake_cards_repository.dart';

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
}

import 'package:mymind/core/data/cards_repository.dart';
import 'package:mymind/core/domain/card.dart';
import 'package:mymind/core/domain/card_operations.dart';
import 'package:mymind/core/domain/enrichment.dart';
import 'package:mymind/core/enrichment/local_enricher.dart';
import 'package:uuid/uuid.dart';

enum SaveTab { url, note, image }

enum SaveOutcome { saved, failed }

class SaveController {
  SaveController({required this.repo, required this.enricher});

  final CardsRepository repo;
  final Enricher enricher;

  Future<SaveOutcome> save({
    required SaveTab tab,
    required String value,
  }) async {
    final card = _draft(tab, value);

    try {
      await repo.insertCard(card);
    } catch (_) {
      return SaveOutcome.failed;
    }

    EnrichmentResult? result;
    try {
      result = enricher.enrich(card);
    } catch (_) {
      // Terminal enrichment failure keeps the card visible for one-tap retry.
    }

    if (result != null) {
      try {
        await repo.updateCard(withEnrichment(card, result));
      } catch (_) {
        try {
          await repo.deleteCard(card.id);
        } catch (_) {
          // A failed rollback still reports failure so the sheet can show it.
        }
        return SaveOutcome.failed;
      }
      return SaveOutcome.saved;
    }

    try {
      await repo.updateCard(card.copyWith(
        enrichmentStage: EnrichmentStage.failed,
        enrichmentError: 'Local enrichment failed',
        updatedAt: DateTime.now(),
      ));
    } catch (_) {
      // A pending card is still honest; a failed write here is not a save failure.
    }
    return SaveOutcome.saved;
  }

  Card _draft(SaveTab tab, String value) {
    final now = DateTime.now();
    return Card(
      id: const Uuid().v4(),
      type: switch (tab) {
        SaveTab.url => CardType.website,
        SaveTab.note => CardType.note,
        SaveTab.image => CardType.image,
      },
      title: value,
      body: value,
      url: tab == SaveTab.url ? value : null,
      imagePath: tab == SaveTab.image ? value : null,
      tags: const [],
      summary: value,
      sourceKind: switch (tab) {
        SaveTab.url => SourceKind.webShare,
        SaveTab.note => SourceKind.manual,
        SaveTab.image => SourceKind.imagePick,
      },
      sourceUrl: tab == SaveTab.url ? value : null,
      createdAt: now,
      updatedAt: now,
    );
  }
}

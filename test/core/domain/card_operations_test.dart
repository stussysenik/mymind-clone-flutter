import 'package:flutter_test/flutter_test.dart';
import 'package:mymind/core/domain/card.dart';
import 'package:mymind/core/domain/card_operations.dart';
import 'package:mymind/core/domain/enrichment.dart';

Card _card({
  CardType type = CardType.note,
  DateTime? archivedAt,
  DateTime? deletedAt,
  DateTime? titleEditedAt,
  DateTime? noteUpdatedAt,
}) {
  return Card(
    id: '1',
    type: type,
    title: 'Title',
    body: 'Body',
    tags: const [],
    summary: '',
    sourceKind: SourceKind.manual,
    createdAt: DateTime(2026, 1, 1),
    updatedAt: DateTime(2026, 1, 1),
    enrichmentStage: EnrichmentStage.pending,
    archivedAt: archivedAt,
    deletedAt: deletedAt,
    titleEditedAt: titleEditedAt,
    noteUpdatedAt: noteUpdatedAt,
  );
}

void main() {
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
    final edited = _card(
      titleEditedAt: DateTime(2026),
      noteUpdatedAt: DateTime(2026),
    );
    final next = withEnrichment(
      edited,
      const EnrichmentResult(
        title: 'Replacement',
        summary: 's',
        tags: ['read'],
        type: CardType.article,
      ),
    );
    expect(next.title, edited.title);
    expect(next.body, edited.body);
    expect(next.tags, ['read']);
  });
}

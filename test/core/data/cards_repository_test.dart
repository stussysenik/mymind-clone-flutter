import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mymind/core/data/app_database.dart';
import 'package:mymind/core/data/cards_repository.dart';
import 'package:mymind/core/domain/card.dart';

Card _card() => Card(
      id: 'card-1',
      type: CardType.note,
      title: 'Title',
      body: 'Body',
      tags: const ['note'],
      summary: 'Body',
      sourceKind: SourceKind.manual,
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    );

void main() {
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

  test('out-of-range persisted type degrades to the generic card', () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    final repo = DriftCardsRepository(db);

    await db.customStatement(
      'INSERT INTO cards (id, type, title, body, url, image_path, tags, '
      'summary, source_kind, source_url, created_at, updated_at, enriched_at, '
      'enrichment_stage, enrichment_error, title_edited_at, note_updated_at, '
      'archived_at, deleted_at) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, '
      '?, ?, ?, ?, ?, ?, ?)',
      [
        'future-card',
        99,
        'From a newer build',
        'Body',
        null,
        null,
        '[]',
        'Body',
        0,
        null,
        0,
        0,
        null,
        0,
        null,
        null,
        null,
        null,
        null,
      ],
    );

    final cards = await repo.watchCards().first;
    expect(cards.single.type, CardType.unknown);

    await db.close();
  });
}

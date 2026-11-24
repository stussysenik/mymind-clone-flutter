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
}

import 'package:drift/drift.dart';

import '../domain/card.dart';
import 'app_database.dart';

abstract class CardsRepository {
  Stream<List<Card>> watchCards();
  Future<Card> insertCard(Card card);
  Future<void> updateCard(Card card);
  Future<void> deleteCard(String id);
  Future<void> seedDemo(List<Card> cards);
}

class DriftCardsRepository implements CardsRepository {
  DriftCardsRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<Card>> watchCards() =>
      _db.select(_db.cards).watch().map((rows) => rows.map(_toCard).toList());

  @override
  Future<Card> insertCard(Card card) async {
    await _db.into(_db.cards).insert(_toCompanion(card));
    return card;
  }

  @override
  Future<void> updateCard(Card card) =>
      _db.update(_db.cards).replace(_toCompanion(card));

  @override
  Future<void> deleteCard(String id) =>
      (_db.delete(_db.cards)..where((row) => row.id.equals(id))).go();

  @override
  Future<void> seedDemo(List<Card> cards) =>
      _db.batch((batch) => batch.insertAllOnConflictUpdate(_db.cards,
          cards.map(_toCompanion).toList()));

  CardsCompanion _toCompanion(Card card) => CardsCompanion(
        id: Value(card.id),
        type: Value(card.type),
        title: Value(card.title),
        body: Value(card.body),
        url: Value(card.url),
        imagePath: Value(card.imagePath),
        tags: Value(card.tags),
        summary: Value(card.summary),
        sourceKind: Value(card.sourceKind),
        sourceUrl: Value(card.sourceUrl),
        createdAt: Value(card.createdAt),
        updatedAt: Value(card.updatedAt),
        enrichedAt: Value(card.enrichedAt),
        enrichmentStage: Value(card.enrichmentStage),
        enrichmentError: Value(card.enrichmentError),
        titleEditedAt: Value(card.titleEditedAt),
        noteUpdatedAt: Value(card.noteUpdatedAt),
        archivedAt: Value(card.archivedAt),
        deletedAt: Value(card.deletedAt),
      );

  Card _toCard(CardRow row) => Card(
        id: row.id,
        type: row.type,
        title: row.title,
        body: row.body,
        url: row.url,
        imagePath: row.imagePath,
        tags: row.tags,
        summary: row.summary,
        sourceKind: row.sourceKind,
        sourceUrl: row.sourceUrl,
        createdAt: row.createdAt,
        updatedAt: row.updatedAt,
        enrichedAt: row.enrichedAt,
        enrichmentStage: row.enrichmentStage,
        enrichmentError: row.enrichmentError,
        titleEditedAt: row.titleEditedAt,
        noteUpdatedAt: row.noteUpdatedAt,
        archivedAt: row.archivedAt,
        deletedAt: row.deletedAt,
      );
}

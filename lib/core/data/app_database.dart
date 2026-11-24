import 'package:drift/drift.dart';

import '../domain/card.dart';

part 'app_database.g.dart';

class StringListConverter extends TypeConverter<List<String>, String> {
  const StringListConverter();

  @override
  List<String> fromSql(String fromDb) =>
      fromDb.isEmpty ? const [] : fromDb.split('\u001f');

  @override
  String toSql(List<String> value) => value.join('\u001f');
}

class CardTypeConverter extends TypeConverter<CardType, int> {
  const CardTypeConverter();

  @override
  CardType fromSql(int fromDb) => fromDb >= 0 && fromDb < CardType.values.length
      ? CardType.values[fromDb]
      : CardType.unknown;

  @override
  int toSql(CardType value) => value.index;
}

@DataClassName('CardRow')
class Cards extends Table {
  TextColumn get id => text()();
  IntColumn get type => integer().map(const CardTypeConverter())();
  TextColumn get title => text()();
  TextColumn get body => text()();
  TextColumn get url => text().nullable()();
  TextColumn get imagePath => text().nullable()();
  TextColumn get tags => text().map(const StringListConverter())();
  TextColumn get summary => text()();
  IntColumn get sourceKind => intEnum<SourceKind>()();
  TextColumn get sourceUrl => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get enrichedAt => dateTime().nullable()();
  IntColumn get enrichmentStage => intEnum<EnrichmentStage>()();
  TextColumn get enrichmentError => text().nullable()();
  DateTimeColumn get titleEditedAt => dateTime().nullable()();
  DateTimeColumn get noteUpdatedAt => dateTime().nullable()();
  DateTimeColumn get archivedAt => dateTime().nullable()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [Cards])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 1;
}

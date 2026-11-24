import 'dart:async';
import 'dart:io';

import 'package:drift/drift.dart' show LazyDatabase, QueryExecutor;
import 'package:drift/native.dart';
import 'package:flutter/material.dart' show ThemeMode;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mymind/core/data/app_database.dart';
import 'package:mymind/core/data/cards_repository.dart';
import 'package:mymind/core/domain/card.dart';
import 'package:mymind/core/enrichment/local_enricher.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqlite3_flutter_libs/sqlite3_flutter_libs.dart';

const _themeKey = 'themeMode';

QueryExecutor _openConnection() => LazyDatabase(() async {
      await applyWorkaroundToOpenSqlite3OnOldAndroidVersions();
      final dir = await getApplicationDocumentsDirectory();
      final file = File(p.join(dir.path, 'mymind.sqlite'));
      return NativeDatabase.createInBackground(file);
    });

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase(_openConnection());
  ref.onDispose(db.close);
  return db;
});

final cardsRepositoryProvider = Provider<CardsRepository>(
  (ref) => DriftCardsRepository(ref.watch(databaseProvider)),
);

final enricherProvider = Provider<Enricher>((ref) => LocalEnricher());

final cardsStreamProvider = StreamProvider<List<Card>>(
  (ref) => ref.watch(cardsRepositoryProvider).watchCards(),
);

final libraryFilterProvider =
    StateProvider<LibraryFilter>((ref) => LibraryFilter.all);
final queryProvider = StateProvider<String>((ref) => '');
final tagFilterProvider = StateProvider<String?>((ref) => null);
final themeModeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.system);

Future<ThemeMode> loadThemeMode() async {
  try {
    final prefs = await SharedPreferences.getInstance();
    return ThemeMode.values.byName(
      prefs.getString(_themeKey) ?? ThemeMode.system.name,
    );
  } catch (_) {
    return ThemeMode.system;
  }
}

Future<void> persistThemeMode(ThemeMode mode) async {
  try {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themeKey, mode.name);
  } catch (_) {
    // Platform absent in widget tests: theme still works for this session.
  }
}

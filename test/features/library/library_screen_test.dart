import 'package:flutter/material.dart' hide Card;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mymind/app/providers.dart';
import 'package:mymind/core/domain/card.dart';
import 'package:mymind/features/library/library_screen.dart';

import '../../support/fake_cards_repository.dart';

Card _card({String title = 'A saved thought'}) => Card(
      id: '1',
      type: CardType.note,
      title: title,
      body: 'Body',
      tags: const ['idea'],
      summary: 'Body',
      sourceKind: SourceKind.manual,
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    );

Future<void> _pump(WidgetTester tester, {required List<Card> cards}) async {
  await tester.pumpWidget(ProviderScope(
    overrides: [
      cardsRepositoryProvider.overrideWithValue(FakeCardsRepository(initial: cards)),
    ],
    child: const MaterialApp(home: LibraryScreen()),
  ));
  await tester.pumpAndSettle();
}

void main() {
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

  testWidgets('theme toggle flips the theme mode provider', (tester) async {
    await _pump(tester, cards: []);
    final container = ProviderScope.containerOf(
      tester.element(find.byType(LibraryScreen)),
    );
    final before = container.read(themeModeProvider);
    await tester.tap(find.byKey(const Key('theme-toggle')));
    await tester.pumpAndSettle();
    expect(container.read(themeModeProvider), isNot(before));
  });
}

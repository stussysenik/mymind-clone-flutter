import 'package:flutter/material.dart' hide Card;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mymind/app/providers.dart';
import 'package:mymind/core/domain/card.dart';
import 'package:mymind/features/detail/card_detail_screen.dart';

import '../../support/fake_cards_repository.dart';

Card _card({
  String title = 'A saved thought',
  EnrichmentStage stage = EnrichmentStage.done,
}) =>
    Card(
      id: '1',
      type: CardType.note,
      title: title,
      body: 'Body',
      tags: const ['idea'],
      summary: 'Body',
      sourceKind: SourceKind.manual,
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
      enrichmentStage: stage,
    );

Future<void> _pump(
  WidgetTester tester, {
  required Card card,
  bool throwOnUpdate = false,
}) async {
  await tester.pumpWidget(ProviderScope(
    overrides: [
      cardsRepositoryProvider.overrideWithValue(FakeCardsRepository(
        initial: [card],
        throwOnUpdate: throwOnUpdate,
      )),
    ],
    child: MaterialApp(home: CardDetailScreen(cardId: card.id)),
  ));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('failed enrichment shows retry and no spinner', (tester) async {
    await _pump(
      tester,
      card: _card(stage: EnrichmentStage.failed),
    );
    expect(find.text('Retry'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);
  });

  testWidgets('editing title then retry keeps the edited title', (tester) async {
    await _pump(tester, card: _card(title: 'Mine'));
    await tester.enterText(find.byKey(const Key('detail-title')), 'Edited');
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(find.text('Edited'), findsOneWidget);
  });

  testWidgets('failed title write shows an error and restores the old title',
      (tester) async {
    await _pump(
      tester,
      card: _card(title: 'Mine'),
      throwOnUpdate: true,
    );
    await tester.enterText(find.byKey(const Key('detail-title')), 'Edited');
    await tester.pumpAndSettle();

    expect(find.text('Could not save'), findsOneWidget);
    expect(find.text('Mine'), findsOneWidget);
  });
}

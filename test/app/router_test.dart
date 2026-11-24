import 'package:flutter/material.dart' hide Card;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mymind/app/app.dart';
import 'package:mymind/app/providers.dart';
import 'package:mymind/core/domain/card.dart';
import 'package:mymind/features/detail/card_detail_screen.dart';

import '../support/fake_cards_repository.dart';

Card _card() => Card(
      id: '1',
      type: CardType.note,
      title: 'A saved note',
      body: 'Body',
      tags: const [],
      summary: 'Body',
      sourceKind: SourceKind.manual,
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    );

void main() {
  testWidgets('tapping a card tile opens detail and back returns to library',
      (tester) async {
    await tester.pumpWidget(ProviderScope(
      overrides: [
        cardsRepositoryProvider
            .overrideWithValue(FakeCardsRepository(initial: [_card()])),
      ],
      child: const MymindApp(),
    ));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('card-tile-1')));
    await tester.pumpAndSettle();
    expect(find.byType(CardDetailScreen), findsOneWidget);

    await tester.tap(find.byKey(const Key('detail-back')));
    await tester.pumpAndSettle();
    expect(find.byType(CardDetailScreen), findsNothing);
  });
}

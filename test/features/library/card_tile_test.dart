import 'package:flutter/material.dart' hide Card;
import 'package:flutter_test/flutter_test.dart';
import 'package:mymind/core/domain/card.dart';
import 'package:mymind/features/library/card_tile.dart';

Card _card({CardType type = CardType.note, EnrichmentStage stage = EnrichmentStage.done}) =>
    Card(
      id: '1',
      type: type,
      title: 'A saved thought',
      body: 'Body of the thought',
      tags: const ['idea'],
      summary: 'Body of the thought',
      sourceKind: SourceKind.manual,
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
      enrichmentStage: stage,
    );

Widget _wrapped(Card card) => MaterialApp(
      home: Scaffold(body: CardTile(card: card, onTap: () {})),
    );

void main() {
  testWidgets('unknown type renders generic card without throwing', (tester) async {
    await tester.pumpWidget(_wrapped(_card(type: CardType.unknown)));
    expect(tester.takeException(), isNull);
    expect(find.byKey(const Key('card-tile-1')), findsOneWidget);
  });

  testWidgets('failed enrichment shows retry label not a spinner', (tester) async {
    await tester.pumpWidget(_wrapped(_card(stage: EnrichmentStage.failed)));
    expect(find.text('Retry'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);
  });
}

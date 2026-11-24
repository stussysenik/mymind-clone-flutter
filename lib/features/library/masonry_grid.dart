import 'package:flutter/material.dart' hide Card;
import 'package:mymind/core/design/tokens.dart';
import 'package:mymind/core/domain/card.dart';
import 'card_tile.dart';

class MasonryGrid extends StatelessWidget {
  const MasonryGrid({required this.cards, required this.onTap, super.key});

  final List<Card> cards;
  final void Function(Card) onTap;

  static const _columnCount = 2;

  @override
  Widget build(BuildContext context) {
    final columns = List<List<Card>>.generate(_columnCount, (_) => <Card>[]);
    final heights = List<int>.filled(_columnCount, 0);

    for (final card in cards) {
      var target = 0;
      for (var i = 1; i < _columnCount; i++) {
        if (heights[i] < heights[target]) target = i;
      }
      columns[target].add(card);
      heights[target] += _weight(card);
    }

    return SingleChildScrollView(
      padding: EdgeInsets.all(AppTokens.gutter),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final column in columns)
            Expanded(
              child: Column(
                children: [
                  for (final card in column)
                    Padding(
                      padding: EdgeInsets.only(bottom: AppTokens.gutter),
                      child: CardTile(
                        card: card,
                        onTap: () => onTap(card),
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  int _weight(Card card) =>
      1 +
      (card.imagePath != null ? 3 : 0) +
      card.summary.length ~/ AppTokens.touchTarget.toInt();
}

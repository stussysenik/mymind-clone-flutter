import 'package:flutter/material.dart' hide Card;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mymind/app/providers.dart';
import 'package:mymind/core/design/tokens.dart';
import 'package:mymind/core/domain/card.dart';

/// Shell placeholder: Task 10 adds editors, archive/trash, and retry.
class CardDetailScreen extends ConsumerWidget {
  const CardDetailScreen({required this.cardId, super.key});

  final String cardId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cards = ref.watch(cardsStreamProvider);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          key: const Key('detail-back'),
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: cards.when(
        data: (items) {
          Card? found;
          for (final card in items) {
            if (card.id == cardId) {
              found = card;
              break;
            }
          }
          if (found == null) {
            return const Center(child: Text('Card not found'));
          }
          return Padding(
            padding: EdgeInsets.all(AppTokens.gutter * 2),
            child: Text(found.title),
          );
        },
        loading: () => const Center(child: Text('Loading card')),
        error: (error, stack) => const Center(child: Text('Could not load card')),
      ),
    );
  }
}

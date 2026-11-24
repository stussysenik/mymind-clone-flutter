import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mymind/app/providers.dart';

/// Shell placeholder: Task 8 replaces this with chips, search, and the save FAB.
class LibraryScreen extends ConsumerWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cards = ref.watch(cardsStreamProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('mymind')),
      body: cards.when(
        data: (items) {
          if (items.isEmpty) {
            return const Center(child: Text('Nothing saved yet'));
          }
          return GridView.count(
            crossAxisCount: 2,
            children: [
              for (final card in items)
                GestureDetector(
                  key: Key('card-tile-${card.id}'),
                  onTap: () => context.go('/card/${card.id}'),
                  child: Card(child: Center(child: Text(card.title))),
                ),
            ],
          );
        },
        loading: () => const Center(child: Text('Loading cards')),
        error: (error, stack) => const Center(child: Text('Could not load cards')),
      ),
    );
  }
}

import 'package:flutter/material.dart' hide Card;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mymind/app/providers.dart';
import 'package:mymind/core/design/tokens.dart';
import 'package:mymind/core/domain/card.dart';
import 'package:mymind/core/domain/card_operations.dart';
import 'package:mymind/features/library/masonry_grid.dart';
import 'package:mymind/features/save/save_sheet.dart';

class LibraryScreen extends ConsumerWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cards = ref.watch(cardsStreamProvider);
    final filter = ref.watch(libraryFilterProvider);
    final query = ref.watch(queryProvider);
    final tag = ref.watch(tagFilterProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('mymind'),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: AppTokens.gutter),
            child: Text(
              '${cards.valueOrNull?.length ?? 0}',
              style: theme.textTheme.bodySmall,
            ),
          ),
          PopupMenuButton<String?>(
            key: const Key('tag-filter'),
            icon: const Icon(Icons.label),
            tooltip: 'Tag',
            onSelected: (value) =>
                ref.read(tagFilterProvider.notifier).state = value,
            itemBuilder: (context) => [
              const PopupMenuItem<String?>(value: null, child: Text('all tags')),
              for (final item in _tags(cards.valueOrNull ?? const []))
                PopupMenuItem<String?>(value: item, child: Text('#$item')),
            ],
          ),
          IconButton(
            key: const Key('theme-toggle'),
            icon: const Icon(Icons.brightness_6),
            tooltip: 'Theme',
            onPressed: () {
              final mode = ref.read(themeModeProvider);
              ref.read(themeModeProvider.notifier).state =
                  mode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(
              AppTokens.gutter,
              AppTokens.gutter,
              AppTokens.gutter,
              AppTokens.gutter / 2,
            ),
            child: TextField(
              key: const Key('search-field'),
              decoration: InputDecoration(
                hintText: 'Search',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppTokens.radius),
                ),
              ),
              onChanged: (value) =>
                  ref.read(queryProvider.notifier).state = value,
            ),
          ),
          SizedBox(
            height: AppTokens.touchTarget,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: AppTokens.gutter),
              children: [
                for (final option in LibraryFilter.values)
                  Padding(
                    padding: EdgeInsets.only(right: AppTokens.gutter / 2),
                    child: FilterChip(
                      label: Text(option.name),
                      selected: filter == option,
                      onSelected: (_) =>
                          ref.read(libraryFilterProvider.notifier).state = option,
                    ),
                  ),
              ],
            ),
          ),
          if (tag != null)
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: EdgeInsets.all(AppTokens.gutter),
                child: ActionChip(
                  label: Text('#$tag'),
                  onPressed: () => ref.read(tagFilterProvider.notifier).state = null,
                ),
              ),
            ),
          Expanded(child: _body(context, cards, filter, query, tag)),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        key: const Key('save-fab'),
        tooltip: 'Save',
        shape: const CircleBorder(),
        onPressed: () => showSaveSheet(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _body(
    BuildContext context,
    AsyncValue<List<Card>> cards,
    LibraryFilter filter,
    String query,
    String? tag,
  ) {
    return cards.when(
      data: (items) {
        final visible = filterCards(items, filter: filter, tag: tag, query: query);
        if (visible.isEmpty) {
          final message = switch (query.trim().isNotEmpty) {
            true => 'No matches',
            false when filter == LibraryFilter.all && tag == null =>
              'Nothing saved yet',
            false => 'Nothing here',
          };
          return Center(child: Text(message));
        }
        return MasonryGrid(
          cards: visible,
          onTap: (card) => context.go('/card/${card.id}'),
        );
      },
      loading: () => const Center(child: Text('Loading cards')),
      error: (error, stack) => const Center(child: Text('Could not load cards')),
    );
  }

  List<String> _tags(List<Card> cards) {
    final tags = <String>{};
    for (final card in cards) {
      tags.addAll(card.tags);
    }
    final sorted = tags.toList()..sort();
    return sorted;
  }
}

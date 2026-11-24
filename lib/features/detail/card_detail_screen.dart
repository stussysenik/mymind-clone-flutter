import 'package:flutter/material.dart' hide Card;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mymind/app/providers.dart';
import 'package:mymind/core/design/tokens.dart';
import 'package:mymind/core/domain/card.dart';
import 'package:mymind/core/domain/card_operations.dart';
import 'package:url_launcher/url_launcher.dart';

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
        title: const Text('Card'),
      ),
      body: cards.when(
        data: (items) {
          final card = _find(items);
          if (card == null) {
            return const Center(child: Text('Card not found'));
          }
          return _DetailBody(key: ValueKey(card.id), card: card);
        },
        loading: () => const Center(child: Text('Loading card')),
        error: (error, stack) =>
            const Center(child: Text('Could not load card')),
      ),
    );
  }

  Card? _find(List<Card> items) {
    for (final card in items) {
      if (card.id == cardId) return card;
    }
    return null;
  }
}

class _DetailBody extends ConsumerStatefulWidget {
  const _DetailBody({required this.card, super.key});

  final Card card;

  @override
  ConsumerState<_DetailBody> createState() => _DetailBodyState();
}

class _DetailBodyState extends ConsumerState<_DetailBody> {
  late Card _latest = widget.card;
  String? _error;
  late final TextEditingController _title =
      TextEditingController(text: widget.card.title);
  late final TextEditingController _note =
      TextEditingController(text: widget.card.body);

  @override
  void dispose() {
    _title.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _write(Card card) async {
    final previous = _latest;
    setState(() {
      _latest = card;
      _error = null;
    });
    try {
      await ref.read(cardsRepositoryProvider).updateCard(card);
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _latest = previous;
        _title.text = previous.title;
        _note.text = previous.body;
        _error = 'Could not save';
      });
    }
  }

  void _editTitle(String value) => _write(_latest.copyWith(
        title: value,
        titleEditedAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ));

  void _editNote(String value) => _write(_latest.copyWith(
        body: value,
        noteUpdatedAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ));

  Future<void> _retry() async {
    final result = ref.read(enricherProvider).enrich(_latest);
    _write(withEnrichment(_latest, result));
  }

  void _toggleArchive() => _write(_latest.copyWith(
        archivedAt: _latest.archivedAt == null ? DateTime.now() : null,
        updatedAt: DateTime.now(),
      ));

  void _toggleTrash() => _write(_latest.copyWith(
        deletedAt: _latest.deletedAt == null ? DateTime.now() : null,
        updatedAt: DateTime.now(),
      ));

  Future<void> _delete() async {
    await ref.read(cardsRepositoryProvider).deleteCard(_latest.id);
    if (mounted) context.go('/');
  }

  Future<void> _openSource() async {
    final url = _latest.sourceUrl;
    if (url == null) return;
    final uri = Uri.tryParse(url);
    if (uri == null) return;
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final actionStyle =
        TextButton.styleFrom(foregroundColor: theme.colorScheme.onSurface);
    final hasMedia = _latest.imagePath != null ||
        _latest.type == CardType.image ||
        _latest.type == CardType.video;

    return SingleChildScrollView(
      padding: EdgeInsets.all(AppTokens.gutter),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (hasMedia)
            AspectRatio(
              aspectRatio: AppTokens.mediaAspect,
              child: ColoredBox(
                color: theme.colorScheme.surfaceContainerHighest,
              ),
            ),
          SizedBox(height: AppTokens.gutter),
          TextField(
            key: const Key('detail-title'),
            controller: _title,
            style: theme.textTheme.titleMedium,
            decoration: const InputDecoration(border: InputBorder.none),
            onChanged: _editTitle,
          ),
          if (_error != null)
            Text(
              _error!,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.error,
              ),
            ),
          if (_latest.summary.isNotEmpty)
            Text(_latest.summary, style: theme.textTheme.bodyMedium),
          SizedBox(height: AppTokens.gutter),
          if (_latest.tags.isNotEmpty)
            Text(
              '#${_latest.tags.join(' #')}',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
          if (_latest.sourceUrl != null) ...[
            SizedBox(height: AppTokens.gutter),
            TextButton(
              key: const Key('detail-source'),
              onPressed: _openSource,
              child: Text(_latest.sourceUrl!),
            ),
          ],
          if (_latest.enrichmentStage == EnrichmentStage.failed)
            Text(
              'Enrichment failed',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.error,
              ),
            ),
          TextField(
            key: const Key('detail-note'),
            controller: _note,
            maxLines: 4,
            decoration: InputDecoration(
              hintText: 'Add a thought',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppTokens.radius),
              ),
            ),
            onChanged: _editNote,
          ),
          SizedBox(height: AppTokens.gutter),
          Wrap(
            spacing: AppTokens.gutter,
            children: [
              TextButton(
                style: actionStyle,
                key: const Key('detail-retry'),
                onPressed: _retry,
                child: const Text('Retry'),
              ),
              TextButton(
                style: actionStyle,
                key: const Key('detail-archive'),
                onPressed: _toggleArchive,
                child: Text(
                  _latest.archivedAt == null ? 'Archive' : 'Restore',
                ),
              ),
              TextButton(
                style: actionStyle,
                key: const Key('detail-trash'),
                onPressed: _toggleTrash,
                child: Text(_latest.deletedAt == null ? 'Trash' : 'Restore'),
              ),
              TextButton(
                style: actionStyle,
                key: const Key('detail-delete'),
                onPressed: _delete,
                child: const Text('Delete'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

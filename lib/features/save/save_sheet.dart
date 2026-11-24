import 'package:flutter/material.dart' hide Card;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mymind/app/providers.dart';
import 'package:mymind/core/design/tokens.dart';
import 'package:mymind/core/domain/card.dart';
import 'package:mymind/core/domain/card_operations.dart';
import 'package:uuid/uuid.dart';

enum SaveTab { url, note, image }

Future<void> showSaveSheet(BuildContext context) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (context) => const _SaveSheet(),
    );

class _SaveSheet extends ConsumerStatefulWidget {
  const _SaveSheet();

  @override
  ConsumerState<_SaveSheet> createState() => _SaveSheetState();
}

class _SaveSheetState extends ConsumerState<_SaveSheet> {
  SaveTab _tab = SaveTab.note;
  final _text = TextEditingController();
  String? _error;
  bool _saving = false;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final value = _text.text.trim();
    if (value.isEmpty) return;

    setState(() => _saving = true);
    final now = DateTime.now();
    final card = Card(
      id: const Uuid().v4(),
      type: switch (_tab) {
        SaveTab.url => CardType.website,
        SaveTab.note => CardType.note,
        SaveTab.image => CardType.image,
      },
      title: value,
      body: value,
      url: _tab == SaveTab.url ? value : null,
      imagePath: _tab == SaveTab.image ? value : null,
      tags: const [],
      summary: value,
      sourceKind: switch (_tab) {
        SaveTab.url => SourceKind.webShare,
        SaveTab.note => SourceKind.manual,
        SaveTab.image => SourceKind.imagePick,
      },
      sourceUrl: _tab == SaveTab.url ? value : null,
      createdAt: now,
      updatedAt: now,
    );

    try {
      final repo = ref.read(cardsRepositoryProvider);
      await repo.insertCard(card);
      final result = ref.read(enricherProvider).enrich(card);
      await repo.updateCard(withEnrichment(card, result));
      if (mounted) Navigator.of(context).pop();
    } catch (_) {
      if (mounted) setState(() => _error = 'Could not save');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppTokens.gutter,
        AppTokens.gutter,
        AppTokens.gutter,
        AppTokens.gutter + MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Save', style: theme.textTheme.titleMedium),
          SizedBox(height: AppTokens.gutter),
          SegmentedButton<SaveTab>(
            segments: const [
              ButtonSegment(value: SaveTab.url, label: Text('URL')),
              ButtonSegment(value: SaveTab.note, label: Text('Note')),
              ButtonSegment(value: SaveTab.image, label: Text('Image')),
            ],
            selected: {_tab},
            onSelectionChanged: (value) => setState(() => _tab = value.first),
          ),
          SizedBox(height: AppTokens.gutter),
          TextField(
            key: const Key('save-field'),
            controller: _text,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: 'Paste a link or type a note',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppTokens.radius),
              ),
            ),
          ),
          if (_error != null)
            Padding(
              padding: EdgeInsets.only(top: AppTokens.gutter),
              child: Text(_error!, style: TextStyle(color: theme.colorScheme.error)),
            ),
          SizedBox(height: AppTokens.gutter),
          SizedBox(
            width: double.infinity,
            height: AppTokens.touchTarget,
            child: FilledButton(
              key: const Key('save-submit'),
              onPressed: _saving ? null : _save,
              child: Text(_saving ? 'saving…' : 'Save'),
            ),
          ),
        ],
      ),
    );
  }
}

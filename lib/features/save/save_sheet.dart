import 'package:flutter/material.dart' hide Card;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mymind/app/providers.dart';
import 'package:mymind/core/design/tokens.dart';
import 'save_controller.dart';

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

    final controller = SaveController(
      repo: ref.read(cardsRepositoryProvider),
      enricher: ref.read(enricherProvider),
    );
    SaveOutcome outcome;
    try {
      outcome = await controller.save(tab: _tab, value: value);
    } catch (_) {
      outcome = SaveOutcome.failed;
    }

    if (!mounted) return;
    if (outcome == SaveOutcome.failed) {
      setState(() {
        _error = 'Could not save';
        _saving = false;
      });
      return;
    }
    Navigator.of(context).pop();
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

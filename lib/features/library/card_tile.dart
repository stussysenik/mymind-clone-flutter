import 'package:flutter/material.dart' hide Card;
import 'package:mymind/core/design/tokens.dart';
import 'package:mymind/core/domain/card.dart';

class CardTile extends StatelessWidget {
  const CardTile({required this.card, required this.onTap, super.key});

  final Card card;
  final VoidCallback onTap;

  Key get tileKey => Key('card-tile-${card.id}');

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasMedia = card.imagePath != null ||
        card.type == CardType.image ||
        card.type == CardType.video;

    return Semantics(
      button: true,
      label: card.title,
      child: InkWell(
        key: tileKey,
        onTap: onTap,
        child: Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            border: Border.all(
              color: theme.dividerColor,
              width: AppTokens.hairline,
            ),
            borderRadius: BorderRadius.circular(AppTokens.radius),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (hasMedia)
                AspectRatio(
                  aspectRatio: AppTokens.mediaAspect,
                  child: ColoredBox(color: theme.colorScheme.surfaceContainerHighest),
                ),
              Padding(
                padding: EdgeInsets.all(AppTokens.gutter),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(card.title, style: theme.textTheme.titleMedium),
                    if (card.summary.isNotEmpty) ...[
                      SizedBox(height: AppTokens.gutter / 2),
                      Text(
                        card.summary,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                    if (card.tags.isNotEmpty) ...[
                      SizedBox(height: AppTokens.gutter),
                      Text(
                        '#${card.tags.join(' #')}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ],
                    if (_stageLabel != null) ...[
                      SizedBox(height: AppTokens.gutter),
                      Text(
                        _stageLabel!,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String? get _stageLabel => switch (card.enrichmentStage) {
        EnrichmentStage.failed => 'Retry',
        EnrichmentStage.pending => 'Saving',
        EnrichmentStage.parsing => 'Parsing',
        EnrichmentStage.classifying => 'Classifying',
        EnrichmentStage.finalizing => 'Finalizing',
        EnrichmentStage.done => null,
      };
}

import 'package:freezed_annotation/freezed_annotation.dart';

import 'card.dart';

part 'enrichment.freezed.dart';

@freezed
abstract class EnrichmentResult with _$EnrichmentResult {
  const factory EnrichmentResult({
    required String title,
    required String summary,
    required List<String> tags,
    required CardType type,
  }) = _EnrichmentResult;
}

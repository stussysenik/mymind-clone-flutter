import 'package:freezed_annotation/freezed_annotation.dart';

part 'card.freezed.dart';

enum CardType {
  article,
  image,
  note,
  product,
  book,
  video,
  audio,
  social,
  movie,
  website,
  unknown,
}

enum SourceKind { manual, webShare, imagePick }

enum EnrichmentStage { pending, parsing, classifying, finalizing, done, failed }

enum LibraryFilter {
  all,
  article,
  image,
  note,
  social,
  video,
  book,
  movie,
  product,
  website,
  archive,
  trash,
}

@freezed
abstract class Card with _$Card {
  const factory Card({
    required String id,
    required CardType type,
    required String title,
    required String body,
    String? url,
    String? imagePath,
    required List<String> tags,
    required String summary,
    required SourceKind sourceKind,
    String? sourceUrl,
    required DateTime createdAt,
    required DateTime updatedAt,
    DateTime? enrichedAt,
    @Default(EnrichmentStage.pending) EnrichmentStage enrichmentStage,
    String? enrichmentError,
    DateTime? titleEditedAt,
    DateTime? noteUpdatedAt,
    DateTime? archivedAt,
    DateTime? deletedAt,
  }) = _Card;
}

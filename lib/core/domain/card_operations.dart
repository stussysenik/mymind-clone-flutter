import 'card.dart';
import 'enrichment.dart';

bool isVisible(Card card) =>
    card.archivedAt == null && card.deletedAt == null;

List<Card> filterCards(
  List<Card> cards, {
  LibraryFilter filter = LibraryFilter.all,
  String? tag,
  String query = '',
}) {
  final needle = query.trim().toLowerCase();

  return cards.where((card) {
    final archived = card.archivedAt != null;
    final trashed = card.deletedAt != null;

    if (filter == LibraryFilter.archive) {
      if (!archived || trashed) return false;
    } else if (filter == LibraryFilter.trash) {
      if (!trashed) return false;
    } else {
      if (!isVisible(card)) return false;
      if (filter != LibraryFilter.all && card.type.name != filter.name) {
        return false;
      }
    }

    if (tag != null && !card.tags.contains(tag)) return false;
    if (needle.isNotEmpty) {
      final haystack =
          '${card.title} ${card.body} ${card.tags.join(' ')}'.toLowerCase();
      if (!haystack.contains(needle)) return false;
    }
    return true;
  }).toList();
}

Card withEnrichment(Card card, EnrichmentResult result) {
  final now = DateTime.now();
  return card.copyWith(
    title: card.titleEditedAt == null ? result.title : card.title,
    summary: result.summary,
    tags: result.tags,
    type: result.type,
    enrichedAt: now,
    updatedAt: now,
    enrichmentStage: EnrichmentStage.done,
    enrichmentError: null,
  );
}

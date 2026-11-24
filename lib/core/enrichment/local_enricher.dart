import '../domain/card.dart';
import '../domain/enrichment.dart';

abstract class Enricher {
  EnrichmentResult enrich(Card card);
}

const Map<String, List<String>> _vocabulary = {
  'read': ['read', 'reading', 'book', 'article'],
  'design': ['design', 'visual', 'typography'],
  'code': ['code', 'coding', 'programming', 'developer'],
  'video': ['video', 'film', 'youtube'],
  'image': ['image', 'photo', 'picture'],
  'note': ['note', 'notes'],
  'work': ['work', 'meeting', 'project'],
  'idea': ['idea', 'thought'],
  'inspiration': ['inspiration', 'inspire'],
};

CardType typeFromHost(String? url) {
  if (url == null) return CardType.note;
  final host = Uri.tryParse(url)?.host.toLowerCase() ?? '';
  if (host.contains('youtube.com') || host.contains('youtu.be')) {
    return CardType.video;
  }
  if (host.contains('x.com') ||
      host.contains('twitter.com') ||
      host.contains('instagram.com')) {
    return CardType.social;
  }
  if (host.contains('letterboxd.com')) return CardType.movie;
  if (host.contains('goodreads.com')) return CardType.book;
  return CardType.website;
}

class LocalEnricher implements Enricher {
  @override
  EnrichmentResult enrich(Card card) {
    final type = card.url != null ? typeFromHost(card.url) : card.type;
    final text = '${card.title} ${card.body}'.toLowerCase();

    final tags = _vocabulary.entries
        .where((entry) => entry.value.any(text.contains))
        .map((entry) => entry.key)
        .toList();
    if (tags.isEmpty) tags.add('untagged');

    final body = card.body;
    final summary = body.length > 200 ? body.substring(0, 200) : body;
    final title = card.title.trim().isNotEmpty
        ? card.title
        : summary.split('\n').first;

    return EnrichmentResult(
      title: title,
      summary: summary,
      tags: tags,
      type: type,
    );
  }
}

import 'package:flutter_test/flutter_test.dart';
import 'package:mymind/core/domain/card.dart';
import 'package:mymind/core/enrichment/local_enricher.dart';

Card _card({required String body, String? url}) => Card(
      id: '1',
      type: CardType.note,
      title: 'Title',
      body: body,
      url: url,
      tags: const [],
      summary: '',
      sourceKind: SourceKind.manual,
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    );

void main() {
  test('host table refines URL type', () {
    expect(typeFromHost('https://youtube.com/watch?v=x'), CardType.video);
    expect(typeFromHost('https://x.com/a/status/1'), CardType.social);
    expect(typeFromHost('https://unknown.example/a'), CardType.website);
    expect(typeFromHost(null), CardType.note);
  });

  test('tags come from the fixed vocabulary and summary is truncated', () {
    final card = _card(body: 'Design and code for reading notes');
    final result = LocalEnricher().enrich(card);
    expect(result.tags, containsAll(['design', 'code', 'read']));
    expect(result.summary.length, lessThanOrEqualTo(200));
  });
}

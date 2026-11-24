import 'dart:async';

import 'package:mymind/core/data/cards_repository.dart';
import 'package:mymind/core/domain/card.dart';

class FakeCardsRepository implements CardsRepository {
  FakeCardsRepository({
    this.throwOnInsert = false,
    List<Card> initial = const [],
  }) : _cards = List<Card>.from(initial);

  final bool throwOnInsert;
  final List<Card> _cards;
  final StreamController<List<Card>> _controller =
      StreamController<List<Card>>.broadcast();

  @override
  Stream<List<Card>> watchCards() async* {
    yield List<Card>.unmodifiable(_cards);
    yield* _controller.stream;
  }

  @override
  Future<Card> insertCard(Card card) async {
    if (throwOnInsert) throw StateError('write failed');
    _cards.add(card);
    _emit();
    return card;
  }

  @override
  Future<void> updateCard(Card card) async {
    final index = _cards.indexWhere((item) => item.id == card.id);
    if (index >= 0) _cards[index] = card;
    _emit();
  }

  @override
  Future<void> deleteCard(String id) async {
    _cards.removeWhere((item) => item.id == id);
    _emit();
  }

  @override
  Future<void> seedDemo(List<Card> cards) async {
    _cards.addAll(cards);
    _emit();
  }

  void _emit() => _controller.add(List<Card>.unmodifiable(_cards));
}

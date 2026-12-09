import 'dart:async';

import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/entities/deck.dart';
import 'package:operalyric/domain/entities/id.dart';

final class InMemoryPlaylistRepository implements IPlaylistRepository {
  final _playlist = <Deck>[];

  @override
  List<Deck> get playlist => _playlist;

  @override
  Future<int> get length => Future.value(_playlist.length);

  @override
  Future<void> addDeck(Deck deck) async {
    if (_playlist.where((d) => d.id == deck.id).isNotEmpty) return;

    _playlist.add(deck);
    _push();
  }

  @override
  Future<void> addDecks(List<Deck> decks) async {
    for (final deck in decks) {
      if (_playlist.where((d) => d.id == deck.id).isNotEmpty) continue;
      _playlist.add(deck);
    }
    _push();
  }

  @override
  Future<bool> containsDeck(EntityId id) {
    return Future.value(_playlist.where((d) => d.id == id).isNotEmpty);
  }

  @override
  Future<Deck?> getAt(int index) {
    if (index < 0) return Future.value(null);

    return Future.value(_playlist.elementAtOrNull(index));
  }

  @override
  Future<Deck?> getById(EntityId id) async {
    return Future.value(_playlist.where((d) => d.id == id).firstOrNull);
  }

  @override
  Future<int> move(int from, int to) {
    final deck = _playlist.removeAt(from);
    _playlist.insert(to, deck);

    _push();
    return Future.value(to);
  }

  @override
  Future<void> removeDeck(EntityId id) async {
    _playlist.removeWhere((d) => d.id == id);
    _push();
  }

  @override
  Future<List<Deck>> getAll() async {
    return List.unmodifiable(_playlist);
  }

  @override
  Future<bool> isEmpty() async {
    return _playlist.isEmpty;
  }

  @override
  Future<void> clear() async {
    _playlist.clear();
    _push();
  }

  final _controller = StreamController<List<Deck>>.broadcast();

  @override
  Stream<List<Deck>> watch() async* {
    yield* _controller.stream;
  }

  void _push() {
    _controller.add(List.unmodifiable(_playlist));
  }
}

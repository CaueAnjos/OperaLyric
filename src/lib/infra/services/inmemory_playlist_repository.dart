import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/entities/deck.dart';
import 'package:operalyric/domain/entities/id.dart';

final class InMemoryPlaylistRepository implements IPlaylistRepository {
  final _playlist = <Deck>[];

  @override
  Future<int> get length => Future.value(_playlist.length);

  @override
  Future<void> addDeck(Deck deck) async {
    if (_playlist.where((d) => d.id == deck.id).isNotEmpty) return;

    _playlist.add(deck);
  }

  @override
  Future<void> addDecks(List<Deck> decks) async {
    for (final deck in decks) {
      await addDeck(deck);
    }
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

    return Future.value(to);
  }

  @override
  Future<void> removeDeck(EntityId id) async {
    _playlist.removeWhere((d) => d.id == id);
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
  }
}

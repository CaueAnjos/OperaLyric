import 'package:operalyric/domain/domain.dart';

abstract interface class IPlaylistRepository {
  Future<List<Deck>> get playlist;
  Future<int> get length;

  Future<bool> containsDeck(EntityId id);

  Future<Deck?> getAt(int index);
  Future<Deck?> getById(EntityId id);

  Future<void> addDeck(Deck deck);
  Future<void> addDecks(List<Deck> deck);
  Future<void> removeDeck(EntityId id);

  Future<int> move(int from, int to);
}

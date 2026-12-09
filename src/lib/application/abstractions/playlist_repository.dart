import 'package:operalyric/domain/domain.dart';

abstract interface class IPlaylistRepository {
  Stream<List<Deck>> watch();
  List<Deck> get playlist;

  Future<bool> containsDeck(EntityId id);

  Future<bool> isEmpty();
  Future<Deck?> getAt(int index);
  Future<Deck?> getById(EntityId id);
  Future<List<Deck>> getAll();

  Future<int> get length;

  Future<void> addDeck(Deck deck);
  Future<void> addDecks(List<Deck> deck);
  Future<void> removeDeck(EntityId id);
  Future<void> clear();

  Future<int> move(int from, int to);
}

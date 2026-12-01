import 'package:OperaLyric/domain/entities/deck.dart';

abstract class DeckAdapter {
  List<String> get fileExtensions;

  Future<Deck?> loadFromFile(String filePath);
  Future<void> saveToFile(Deck deck);
}

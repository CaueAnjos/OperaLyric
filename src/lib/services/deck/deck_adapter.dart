import 'package:operalyric/domain/entities/deck.dart';
import 'package:operalyric/services/parsers/expressions/expression.dart';

abstract class DeckAdapter {
  List<String> get fileExtensions;

  Future<Evaluation<Deck>?> loadFromFile(String filePath);
  Future<void> saveToFile(Deck deck);
}

import 'package:operalyric/domain/domain.dart';

sealed class DeckLoaderResult {
  final String message;

  DeckLoaderResult({this.message = ""});
}

final class DeckLoaderSuccess extends DeckLoaderResult {
  final Deck loaded;

  DeckLoaderSuccess({required this.loaded});
}

final class DeckLoaderCouldNotLoad extends DeckLoaderResult {
  DeckLoaderCouldNotLoad({required super.message});
}

abstract interface class IDeckLoader {
  Future<DeckLoaderResult> load(Deck deck);
}

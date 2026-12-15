import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:operalyric/domain/domain.dart';

part 'deck_parser.freezed.dart';

@freezed
sealed class DeckParserResult with _$DeckParserResult {
  const factory DeckParserResult.success({required Deck parsedDeck}) =
      DeckParserSuccess;

  const factory DeckParserResult.faild({required String message}) =
      DeckParserFaild;

  const factory DeckParserResult.fileDoesNotExist() =
      DeckParserFileDoesNotExist;
}

abstract interface class IDeckParser {
  Future<DeckParserResult> parse(String path);
}

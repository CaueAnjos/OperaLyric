import 'dart:convert';
import 'dart:io';

import 'package:operalyric/application/application.dart';
import 'package:operalyric/services/parsers/markdown_parser.dart';
import 'package:path/path.dart';

// TODO: refactor all services related to parsing into a folder!
// don't forget the expression and the tokenizer, hide them!
final class MarkdownDeckParser implements IDeckParser {
  @override
  Future<DeckParserResult> parse(String path) async {
    path = absolute(normalize(path));

    final file = File(path);

    if (!await file.exists()) {
      return DeckParserResult.fileDoesNotExist();
    }

    final textStream = file.openRead().transform(utf8.decoder);
    final eval = await MarkdownParser.parse(textStream);

    if (eval.failed) {
      return DeckParserResult.faild(message: eval.failureMessage);
    }

    return DeckParserResult.success(
      parsedDeck: eval.result!.copyWith(filePath: path),
    );
  }
}

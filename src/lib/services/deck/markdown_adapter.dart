import 'dart:convert';
import 'dart:io';

import 'package:operalyric/domain/entities/deck.dart';
import 'package:operalyric/services/deck/deck_adapter.dart';
import 'package:operalyric/services/encoders/deck_to_markdown.dart';
import 'package:operalyric/services/parsers/expressions/expression.dart';
import 'package:operalyric/services/parsers/markdown_parser.dart';
import 'package:path/path.dart' as path;

final class MarkdownAdapter implements DeckAdapter {
  @override
  List<String> get fileExtensions => const ['md'];

  Future<Evaluation<Deck>> parseStream(Stream<String> lines) async {
    return MarkdownParser.parse(lines);
  }

  @override
  Future<Evaluation<Deck>?> loadFromFile(String filePath) async {
    final file = File(filePath);
    if (!await file.exists()) return null;

    final lines = file.openRead().transform(utf8.decoder);

    final eval = await parseStream(lines);
    if (eval.successful) {
      eval.result = eval.result!.copyWith(filePath: path.normalize(filePath));
    }

    return eval;
  }

  @override
  Future<void> saveToFile(Deck deck) async {
    var filePath = deck.filePath;
    if (filePath == null) return;

    filePath = path.setExtension(filePath, fileExtensions[0]);

    final file = File(filePath);
    await file.create(recursive: true);
    await file.writeAsString(await encodeDeck(deck));
  }

  Future<String> encodeDeck(Deck deck) async {
    return DeckToMarkdown.encode(deck).join();
  }
}

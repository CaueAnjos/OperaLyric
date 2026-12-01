import 'dart:convert';
import 'dart:io';

import 'package:OperaLyric/domain/entities/deck.dart';
import 'package:OperaLyric/domain/entities/slide.dart';
import 'package:OperaLyric/services/deck/deck_adapter.dart';
import 'package:OperaLyric/services/encoders/deck_to_markdown.dart';
import 'package:OperaLyric/services/parsers/markdown_parser.dart';
import 'package:path/path.dart' as path;

class MarkdownAdapter implements DeckAdapter {
  @override
  List<String> get fileExtensions => const ["md"];

  Future<Deck> parseStream(Stream<String> lines) async {
    final eval = await MarkdownParser.parse(lines);
    if (eval.failed) {
      throw FormatException(eval.failureMessage);
    }

    return eval.result!;
  }

  @override
  Future<Deck?> loadFromFile(String filePath) async {
    final file = File(filePath);
    if (!await file.exists()) return null;

    final lines = file.openRead().transform(utf8.decoder);

    final deck = await parseStream(lines);
    deck.filePath = path.normalize(filePath);

    return deck;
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
    return await DeckToMarkdown.encode(deck).join();
  }
}

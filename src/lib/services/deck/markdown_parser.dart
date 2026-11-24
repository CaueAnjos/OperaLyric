import 'dart:convert';
import 'dart:io';

import 'package:OperaLyric/domain/entities/deck.dart';
import 'package:OperaLyric/domain/entities/slide.dart';
import 'package:OperaLyric/domain/entities/slide_layout.dart';
import 'package:OperaLyric/domain/entities/slide_theme.dart';
import 'package:OperaLyric/services/deck/deck_parser.dart';
import 'package:path/path.dart' as path;

class MarkdownParser implements DeckParser {
  @override
  List<String> get fileExtensions => const ["md"];

  static final _headingRegex = RegExp(r"^<!--(?<attributes>.*)-->$");
  static final _headerRegex = RegExp(r"^#(?<title>.*)");
  static final _separetorRegex = RegExp(r"^---$");

  Future<Deck> parseStream(Stream<String> lines) async {
    var slides = <Slide>[];
    var attributes = <String, String>{};
    var title = "";
    var body = StringBuffer();

    await for (final line in lines) {
      // Match for attributes
      var match = _headingRegex.firstMatch(line);
      if (match != null) {
        var attrs = match.namedGroup("attributes")?.split("; ");
        if (attrs != null) {
          for (final attr in attrs) {
            final keyValue = attr.split(": ");
            if (keyValue.length < 2) continue;

            attributes[keyValue[0].trim().toLowerCase()] = keyValue[1].trim();
          }
        }
        continue;
      }

      // Match for header
      match = _headerRegex.firstMatch(line);
      if (match != null) {
        title = match.namedGroup("title")?.trim() ?? "";
        continue;
      }

      // Match for separator
      match = _separetorRegex.firstMatch(line);
      if (match != null) {
        slides.add(Slide(
            title: title,
            body: body.toString(),
            layout: slideLayouts[attributes["layout"]] ?? SlideLayout.title,
            theme:
                SlideTheme.kThemes[attributes["theme"]] ?? SlideTheme.stage));

        body.clear();
        continue;
      }

      // Write the line as if it is part of body
      if (line.isNotEmpty) {
        body
          ..write(body.isEmpty ? '' : '\n')
          ..write(line);
      }
    }

    slides.add(Slide(
        title: title,
        body: body.toString(),
        layout: slideLayouts[attributes["layout"]] ?? SlideLayout.title,
        theme: SlideTheme.kThemes[attributes["theme"]] ?? SlideTheme.stage));

    return Deck(slides);
  }

  @override
  Future<Deck?> loadFromFile(String filePath) async {
    final file = File(filePath);
    if (!await file.exists()) return null;

    final lines =
        file.openRead().transform(utf8.decoder).transform(const LineSplitter());

    return parseStream(lines);
  }

  @override
  Future<void> saveToFile(Deck deck) async {
    var filePath = deck.filePath;
    if (filePath == null) return;

    filePath = path.setExtension(filePath, fileExtensions[0]);

    final file = File(filePath);
    await file.create(recursive: true);
    await file.writeAsString(encodeDeck(deck));
  }

  String encodeDeck(Deck deck) {
    var out = StringBuffer();

    for (int i = 0; i < deck.slides.length; i++) {
      var encodedSlide = _encodeSlide(deck.slides[i], includeSeparator: i > 0);
      out.write(encodedSlide);
    }

    return out.toString();
  }

  StringBuffer _encodeSlideSeparetor() {
    return (StringBuffer()..write("\n\n---\n\n"));
  }

  StringBuffer _encodeSlideHeading(Slide slide,
      {bool includeSeparator = false}) {
    var out = includeSeparator ? _encodeSlideSeparetor() : StringBuffer();
    return (out
      ..write("<!-- ")
      ..write("layout: ")
      ..write(slide.layout.name.trim().toLowerCase())
      ..write("; ")
      ..write("theme: ")
      ..write(slide.theme.name.trim())
      ..writeln(" -->"));
  }

  StringBuffer _encodeSlide(Slide slide, {bool includeSeparator = false}) {
    var out = _encodeSlideHeading(slide, includeSeparator: includeSeparator);

    if (slide.title.isNotEmpty) {
      out
        ..write("# ")
        ..writeln(slide.title.trim());
    }

    out
      ..writeln("")
      ..write(slide.body);

    return out;
  }
}

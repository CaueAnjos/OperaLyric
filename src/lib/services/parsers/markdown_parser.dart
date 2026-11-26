import 'dart:convert';

import 'package:OperaLyric/services/parsers/tokenizer.dart';
import 'package:OperaLyric/domain/entities/deck.dart';
import 'package:async/async.dart';

import "expressions/meta_attr_line_exp.dart";

abstract class MarkdownParser {
  static Future<Deck?> parse(Stream<String> text) async {
    final lines = text.transform(const LineSplitter());
    await for (final line in lines) {
      final tokens =
          StreamQueue(Stream.value(line).transform(const Tokenizer()));

      var eval = await MetaAttibuteLineExp.evaluate(tokens);

      // No expression evaluated
      if (eval == null) return null;

      var layout = SlideLayout.title;
      if (eval["layout"] is String) {
        layout =
            SlideLayout.values.asMap()[eval["layout"]] ?? SlideLayout.title;
      }

      var theme = SlideTheme.stage;
      if (eval["theme"] is String) {
        theme = SlideTheme.fromName(eval["theme"]);
      }

      return Slide(layout: layout, theme: theme);
    }

    return null;
  }
}

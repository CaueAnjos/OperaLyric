import 'dart:async';

import 'package:OperaLyric/services/parsers/expressions/expression.dart';
import 'package:OperaLyric/services/parsers/tokenizer.dart';

class TitleExp extends Expression<String> {
  static final _trigger = RegExp(r"^#+ $");
  static final _tokenDelimiter = RegExp(r"#+ |.+");

  @override
  Future<String?> evaluate(TokenStream tokens) async {
    tokens.tokenize(_tokenDelimiter);

    // Needs to be at the begin of the line
    if (tokens.cursor != 0) return null;

    if (_trigger.firstMatch(tokens.peek.toString()) == null) return null;
    tokens.consume;

    // The `title` should be matched here
    // # this is a title
    //   ^^^^^^^^^^^^^^^ => this the second token `RegExp(r"#+ |.+")`
    return tokens.consume.toString();
  }
}

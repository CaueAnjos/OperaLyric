import 'dart:async';

import 'package:OperaLyric/services/parsers/expressions/expression.dart';
import 'package:async/async.dart';

/// TitleExp needs a custom `Tokenizer`
class TitleTokenizer extends StreamTransformerBase<String, String> {
  const TitleTokenizer();

  static final _tokenDelimiter = RegExp(r"\S+");

  @override
  Stream<String> bind(Stream<String> stream) async* {
    await for (final chunck in stream) {
      for (final match in _tokenDelimiter.allMatches(chunck)) {
        final token = match.group(0);
        if (token == null) continue;

        yield token;
      }
    }
  }
}

class TitleExp extends Expression<String> {
  static final _trigger = RegExp(r"^#+$");

  @override
  Future<String?> evaluate(StreamQueue<String> tokens) async {
    var token = await tokens.peek;
    if (_trigger.firstMatch(token) == null) return null;
    await tokens.next;

    // Start evaluating the title
    final textAccumulator = StringBuffer();
    var hasNext = await tokens.hasNext;

    while (true) {
      token = await tokens.next;

      textAccumulator.write(token);
      hasNext = await tokens.hasNext;

      if (hasNext) {
        textAccumulator.write(" ");
      } else {
        return textAccumulator.toString();
      }
    }
  }
}

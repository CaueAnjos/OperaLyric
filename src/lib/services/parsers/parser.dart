class ParserContext<T> {
  ParserContext(this.currentToken, this.previousToken, this.previousTokenDesc,
      this.contextStack, this.result);

  String currentToken;

  String previousToken;
  TokenDescription<T>? previousTokenDesc;

  List<String> contextStack;
  T result;
}

typedef TokenRule<T> = void Function(ParserContext<T>);

class TokenDescription<T> {
  TokenDescription(this.regex, this.rule);

  final RegExp regex;
  final TokenRule<T> rule;
}

abstract class Parser<T> {
  Parser(this.tokenMap);

  final Map<String, List<TokenDescription<T>>> tokenMap;
  final contextStack = <String>[];

  T buildParseResult();

  Future<T> parse(Stream<String> tokens) async {
    final out = buildParseResult();

    var prevToken = "";
    TokenDescription<T>? prevTokenDesc;

    await for (final token in tokens) {
      final context = contextStack.lastOrNull ?? "default";

      if (!tokenMap.containsKey(context)) continue;

      for (final tokenDesc in tokenMap[context]!) {
        final match = tokenDesc.regex.firstMatch(token);
        if (match == null) continue;

        tokenDesc.rule(
            ParserContext(token, prevToken, prevTokenDesc, contextStack, out));

        prevTokenDesc = tokenDesc;
        prevToken = token;

        break;
      }
    }

    return out;
  }
}

import 'package:OperaLyric/services/parsers/expressions/expression.dart';
import 'package:OperaLyric/services/parsers/tokenizer.dart';

/// Expression: `---`
class SlideDelimiterExp extends Expression<Object> {
  static final _separatorDelimiter = RegExp(r"^-{3,}\s*$");

  @override
  Future<Evaluation<Object>> evaluate(TokenStream tokens) async {
    final line =
        !tokens.hasTokens ? await tokens.peekRelevantLine : tokens.peek.line;

    if (line == null || _separatorDelimiter.firstMatch(line) == null) {
      return Evaluation.error(tokens, "this line is not a separator");
    }

    await tokens.goToRelevantLine;
    if (await tokens.hasLines) {
      await tokens.nextLine;
    }

    return Evaluation.success(Object);
  }
}

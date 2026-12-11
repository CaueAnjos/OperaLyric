import 'package:operalyric/services/parsers/expressions/expression.dart';
import 'package:operalyric/services/parsers/tokenizer.dart';

/// Expression: `---`
final class SlideDelimiterExp extends Expression<Object> {
  static final _separatorDelimiter = RegExp(r"^-{3,}\s*$");

  @override
  Future<Evaluation<bool>> evaluate(TokenStream tokens) async {
    final line = await tokens.peekRelevantLine;

    if (line == null || _separatorDelimiter.firstMatch(line) == null) {
      return Evaluation.error(tokens, "this line is not a separator");
    }

    await tokens.goToRelevantLine;
    await tokens.nextLine;

    return Evaluation.success(true);
  }
}

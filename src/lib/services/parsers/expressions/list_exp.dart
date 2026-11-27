import 'package:OperaLyric/services/parsers/expressions/expression.dart';
import 'package:OperaLyric/services/parsers/expressions/raw_value_exp.dart';
import 'package:OperaLyric/services/parsers/tokenizer.dart';

/// Expression: `[RawValueExp]` or `[RawValueExp], [RawValueExp], [RawValueExp]`
class ListExp extends Expression<List<dynamic>> {
  static final _tokenDelimiter = RegExp(r', *|[^\s,]+');

  @override
  Future<Evaluation<List<dynamic>>> evaluate(TokenStream tokens) async {
    tokens.tokenize(_tokenDelimiter);

    final values = <dynamic>[];

    while (tokens.hasTokens) {
      final valueExp = RawValueExp();

      final eval = await valueExp.evaluate(tokens);
      if (eval.failed) {
        return Evaluation.error(tokens, eval.failureReason);
      }

      values.add(eval.result);

      final separator = tokens.hasTokens ? tokens.peek.toString() : "";
      if (!separator.startsWith(",")) {
        break;
      }

      tokens.consume;
    }

    if (values.isEmpty) {
      return Evaluation.error(
          tokens, "expected to find a raw value token, but did not find any");
    }

    return Evaluation.success(values);
  }
}

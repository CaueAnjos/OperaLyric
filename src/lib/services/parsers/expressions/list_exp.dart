import 'package:operalyric/services/parsers/expressions/expression.dart';
import 'package:operalyric/services/parsers/expressions/raw_value_exp.dart';
import 'package:operalyric/services/parsers/tokenizer.dart';

/// Expression: `[RawValueExp]` or `[RawValueExp], [RawValueExp], [RawValueExp]`
final class ListExp extends Expression<List<dynamic>> {
  static final _separator = RegExp(r" *, *");
  static final _tokenDelimiter = RegExp(r" *, *|[^\s,]+");

  @override
  Future<Evaluation<List<dynamic>>> evaluate(TokenStream tokens) async {
    final values = <dynamic>[];

    while (tokens.hasTokens) {
      tokens.tokenize(_tokenDelimiter);

      if (values.isNotEmpty) {
        final separator = tokens.peek?.toString() ?? "";
        if (_separator.firstMatch(separator) == null) {
          break;
        }
        tokens.consume;
      }

      final valueExp = RawValueExp();
      final eval = await valueExp.evaluate(tokens);
      if (eval.failed) {
        return Evaluation.error(tokens, eval.failureReason);
      }

      values.add(eval.result);
    }

    if (values.isEmpty) {
      return Evaluation.error(
          tokens, "expected to find a raw value token, but did not find any");
    }

    return Evaluation.success(values);
  }
}

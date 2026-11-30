import 'package:OperaLyric/services/parsers/expressions/expression.dart';
import 'package:OperaLyric/services/parsers/expressions/key_value_exp.dart';
import 'package:OperaLyric/services/parsers/tokenizer.dart';

typedef MetaAttributes = Map<String, List<dynamic>>;

/// Expression: `<!-- key: value; key2: value2 -->`
class MetaAttibuteLineExp extends Expression<MetaAttributes> {
  static const _triggerStart = "<!--";
  static const _triggerEnd = "-->";

  @override
  Future<Evaluation<MetaAttributes>> evaluate(TokenStream tokens) async {
    if (tokens.cursor != 0) {
      return Evaluation.error(
          tokens, "metta attr line should be at the start of the line");
    }

    var token = tokens.hasTokens ? tokens.peek.toString() : "";
    if (token != _triggerStart) {
      return Evaluation.error(tokens,
          "expected to find `$_triggerStart` token, but found `$token`");
    }
    tokens.consume;

    final attrs = MetaAttributes();

    while (tokens.hasTokens) {
      final keyValueExp = KeyValueExp();
      final eval = await keyValueExp.evaluate(tokens);
      if (eval.failed) {
        return Evaluation.error(tokens, eval.failureReason);
      }

      attrs[eval.result!.$1] = eval.result!.$2;
      tokens.tokenize();

      final separator = tokens.hasTokens ? tokens.peek.toString() : "";
      if (separator != ";" && separator != _triggerEnd) {
        return Evaluation.error(tokens,
            "expected to find `;` or `$_triggerEnd` token, but found `$separator`");
      }

      tokens.consume;

      if (separator == _triggerEnd) break;
    }

    await tokens.nextLine;

    return Evaluation.success(attrs);
  }
}

import 'package:operalyric/services/parsers/expressions/expression.dart';
import 'package:operalyric/services/parsers/tokenizer.dart';

/// Expression: `1`, `1.5` `text`, `'text'` or `'text'`
final class RawValueExp extends Expression<dynamic> {
  static final _validRawValue =
      RegExp(r'''["'](?<value>[^"']*)["']|(?<value>[\w.]+)''');
  static final _tokenDelimiter = RegExp(r'''["'][^"']*["']|[\w.]+|\S''');

  @override
  Future<Evaluation<dynamic>> evaluate(TokenStream tokens) async {
    tokens.tokenize(_tokenDelimiter);

    if (!tokens.hasTokens) {
      return Evaluation.error(
          tokens, 'expected to find a token, but did not find any');
    }

    final token = tokens.peek?.toString() ?? '';
    final match = _validRawValue.firstMatch(token);

    if (match == null) {
      return Evaluation.error(tokens, '`$token` is not a valid raw value');
    }

    tokens.consume;

    final text = match.namedGroup('value') ?? '';
    final num = int.tryParse(token) ?? double.tryParse(token);
    final value = num ?? text;

    return Evaluation.success(value);
  }
}

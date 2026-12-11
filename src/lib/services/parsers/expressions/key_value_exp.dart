import 'package:operalyric/services/parsers/expressions/expression.dart';
import 'package:operalyric/services/parsers/expressions/list_exp.dart';
import 'package:operalyric/services/parsers/tokenizer.dart';

typedef KeyValue = (String key, List<dynamic> value);

/// Expression: `key: [ValueExp]`, `'key': [ValueExp]` or `"key": [ValueExp]`
final class KeyValueExp extends Expression<KeyValue> {
  static final _validKey = RegExp(r'''["'](?<key>[^"']+)["']|(?<key>\w+)''');
  static final _tokenDelimiter = RegExp(r''':|["'][^"']+["']|\w+|\S''');

  @override
  Future<Evaluation<KeyValue>> evaluate(TokenStream tokens) async {
    tokens.tokenize(_tokenDelimiter);

    var key = tokens.peek?.toString() ?? '';
    final match = _validKey.firstMatch(key);
    if (match == null) {
      return Evaluation.error(
          tokens, 'expected to find a valid key token, but found `$key`');
    }

    key = match.namedGroup('key')!;
    tokens.consume;

    final separetor = tokens.peek?.toString() ?? '';
    if (separetor != ':') {
      return Evaluation.error(tokens,
          'expected to find a key separetor token, but found `$separetor`');
    }

    tokens.consume;

    final listExp = ListExp();
    final eval = await listExp.evaluate(tokens);
    if (eval.failed) {
      return Evaluation.error(tokens, eval.failureReason);
    }

    return Evaluation.success((key, eval.result!));
  }
}

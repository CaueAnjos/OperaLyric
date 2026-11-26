import 'package:OperaLyric/services/parsers/expressions/expression.dart';
import 'package:OperaLyric/services/parsers/expressions/meta_attr_line_value_exp.dart';
import 'package:async/async.dart';

typedef MetaAttributes = Map<String, List<String>>;

class MetaAttibuteLineExp extends Expression<MetaAttributes> {
  static const _triggerStart = "<!--";
  static const _triggerEnd = "-->";

  static final _validAttrKey = RegExp(r"\w+");

  @override
  Future<MetaAttributes?> evaluate(StreamQueue<String> tokens) async {
    var token = await tokens.peek;
    if (token != _triggerStart) return null;
    await tokens.next;

    final attrs = <String, List<String>>{};

    // Expect to see Attributes
    token = await tokens.next;
    while (true) {
      // Expect to see the end
      // The only way to return the attrs
      if (token == _triggerEnd) return attrs;

      // Expect to see a valid key
      if (_validAttrKey.firstMatch(token) == null) {
        throw FormatException("Malformed key in the key attribute");
      }

      final key = token;
      token = await tokens.next;

      if (token != ":") {
        throw FormatException(
            "A `:` was expected between an attribute key and its value, but `$token` was found.");
      }

      // Expect to see at least one value
      final valueExp = MetaAttrLineValueExp();
      final values = await valueExp.evaluate(tokens);

      if (values == null || values.isEmpty) {
        throw FormatException("Malformed value in the key attribute");
      }

      attrs[key] = values;

      token = await tokens.next;

      if (token != ";" && token != _triggerEnd) {
        throw FormatException("A `;` was expected, but `$token` was found.");
      } else if (token == ";") {
        token = await tokens.next;
      }
    }
  }
}

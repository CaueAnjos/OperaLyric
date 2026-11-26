import 'package:OperaLyric/services/parsers/expressions/expression.dart';
import 'package:async/async.dart';

class MetaAttrLineValueExp extends Expression<List<String>> {
  static final _validAttrValue = RegExp(r"\w+");

  @override
  Future<List<String>?> evaluate(StreamQueue<String> tokens) async {
    final values = <String>[];

    var token = await tokens.peek;
    while (_validAttrValue.firstMatch(token) != null) {
      await tokens.next;
      values.add(token);

      if (await tokens.peek == ",") {
        await tokens.next;
      }

      token = await tokens.peek;
    }

    return values;
  }
}

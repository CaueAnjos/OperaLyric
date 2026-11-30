import 'package:OperaLyric/services/parsers/expressions/expression.dart';
import 'package:OperaLyric/services/parsers/tokenizer.dart';

/// Expression: `this is a body`
///```
///This is a big body
///```
class BodyExp extends Expression<String> {
  static final _bodyEnd = RegExp(r"^-+$|^-*\s*\n|^$");

  @override
  Future<Evaluation<String>> evaluate(TokenStream tokens) async {
    if (tokens.cursor != 0) {
      return Evaluation.error(
          tokens, "body should begin at the start of the line");
    }

    final body = StringBuffer();

    while (!tokens.hasTokens) {
      if (!await tokens.hasLines) {
        return Evaluation.error(tokens, "expected to see at least one line");
      }
      await tokens.nextLine;
    }

    var line = tokens.peek.line;
    while (_bodyEnd.firstMatch(line) == null) {
      body.writeln(line);

      line = await tokens.hasLines ? await tokens.nextLine : "";
    }

    final out = body.toString().trim();

    if (out.isEmpty) {
      return Evaluation.error(tokens, "body is empty");
    }

    return Evaluation.success(out);
  }
}

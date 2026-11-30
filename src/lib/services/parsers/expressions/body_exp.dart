import 'package:OperaLyric/services/parsers/expressions/expression.dart';
import 'package:OperaLyric/services/parsers/expressions/slide_delimiter_exp.dart';
import 'package:OperaLyric/services/parsers/tokenizer.dart';

/// Expression: `this is a body`
///```
///This is a big body
///---
///```
class BodyExp extends Expression<String> {
  Future<bool> isBodyEmpty(TokenStream tokens) async {
    final delimiterExp = SlideDelimiterExp();
    if ((await delimiterExp.evaluate(tokens)).successful) {
      return true;
    }

    var line = await tokens.peekRelevantLine;
    if (line != null) {
      return false;
    }

    return true;
  }

  @override
  Future<Evaluation<String>> evaluate(TokenStream tokens) async {
    if (tokens.cursor != 0) {
      return Evaluation.error(
          tokens, "body should begin at the start of the line");
    }

    if (await isBodyEmpty(tokens)) return Evaluation.success("");

    final body = StringBuffer();
    var line = await tokens.goToRelevantLine;

    while (line != null) {
      final delimiterExp = SlideDelimiterExp();
      if ((await delimiterExp.evaluate(tokens)).successful) break;

      body.writeln(line);

      line = await tokens.hasLines ? await tokens.nextLine : null;
    }

    final out = body.toString().trim();

    return Evaluation.success(out);
  }
}

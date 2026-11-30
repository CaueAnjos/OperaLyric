import 'package:OperaLyric/services/parsers/expressions/expression.dart';
import 'package:OperaLyric/services/parsers/tokenizer.dart';

/// Expression: `# This is a title`
class TitleExp extends Expression<String> {
  static final _trigger = RegExp(r"^#+ $");
  static final _tokenDelimiter = RegExp(r"#+ |.+");

  @override
  Future<Evaluation<String>> evaluate(TokenStream tokens) async {
    tokens.tokenize(_tokenDelimiter);

    if (tokens.cursor != 0) {
      return Evaluation.error(
          tokens, "title should be at the start of the line");
    }

    final token = tokens.hasTokens ? tokens.peek.toString() : "";
    if (_trigger.firstMatch(token) == null) {
      return Evaluation.error(tokens, "this is not a title");
    }

    tokens.consume;

    if (!tokens.hasTokens) {
      return Evaluation.error(
          tokens, "expected to find a title token, but did not find any");
    }

    final title = tokens.consume.toString();
    await tokens.nextLine;

    return Evaluation.success(title);
  }
}

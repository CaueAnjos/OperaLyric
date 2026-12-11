import 'package:operalyric/services/parsers/expressions/expression.dart';
import 'package:operalyric/services/parsers/tokenizer.dart';

/// Expression: `# This is a title`
final class TitleExp extends Expression<String> {
  static final _titleLine = RegExp(r"^#+ (?<title>.+)$");

  @override
  Future<Evaluation<String>> evaluate(TokenStream tokens) async {
    if (tokens.cursor != 0) {
      return Evaluation.error(
          tokens, "title should be at the start of the line");
    }

    final match = _titleLine.firstMatch(tokens.currentLine);
    if (match == null) {
      return Evaluation.error(tokens, "this is not a title");
    }

    final title = match.namedGroup("title")!.trim();
    await tokens.nextLine;

    return Evaluation.success(title);
  }
}

import 'package:OperaLyric/services/parsers/expressions/title_exp.dart';
import 'package:OperaLyric/services/parsers/tokenizer.dart';
import 'package:test/test.dart';

void main() {
  group("TitleExp", () {
    test("should evaluate a title", () async {
      final encodedTitle = "# this is a title!";

      final tokens = TokenStream(Stream.value(encodedTitle));
      await tokens.nextLine;

      final titleExp = TitleExp();
      final title = await titleExp.evaluate(tokens);

      expect(title, "this is a title!");
    });

    test("should not evaluate non title", () async {
      final encodedTitle = "this is something else!";

      final tokens = TokenStream(Stream.value(encodedTitle));
      await tokens.nextLine;

      final titleExp = TitleExp();
      final title = await titleExp.evaluate(tokens);

      expect(title, null);
    });
  });
}

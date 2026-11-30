import 'package:OperaLyric/services/parsers/expressions/slide_delimiter_exp.dart';
import 'package:OperaLyric/services/parsers/tokenizer.dart';
import 'package:test/test.dart';

void main() {
  group("SlideDelimiterExp", () {
    test("should consume the delimiter", () async {
      final text = '''




---
# This is the next slide
''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final delimiterExp = SlideDelimiterExp();
      final eval = await delimiterExp.evaluate(tokens);

      expect(eval.failureMessage, "");
      expect(eval.successful, true);
      expect(eval.failed, false);
      expect(tokens.lineNumber, 5);
      expect(tokens.cursor, 0);
      expect(tokens.peek.line, "# This is the next slide");
    });

    test("should not consume lines when there is no delimiter", () async {
      final text = '''




---a
# This is the next slide
''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final delimiterExp = SlideDelimiterExp();
      final eval = await delimiterExp.evaluate(tokens);

      expect(eval.successful, false);
      expect(eval.failed, true);

      expect(await tokens.nextLine, "");
    });

    test("should evaluate when the delimiter is in the line", () async {
      final text = '''
---
# This is the next slide
''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final delimiterExp = SlideDelimiterExp();
      final eval = await delimiterExp.evaluate(tokens);

      expect(eval.successful, true);
      expect(eval.failed, false);
    });
  });
}

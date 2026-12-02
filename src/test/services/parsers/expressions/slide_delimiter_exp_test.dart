import 'package:flutter_test/flutter_test.dart';
import 'package:OperaLyric/services/parsers/expressions/slide_delimiter_exp.dart';
import 'package:OperaLyric/services/parsers/tokenizer.dart';

void main() {
  group("SlideDelimiterExp", () {
    late SlideDelimiterExp exp;

    setUp(() {
      exp = SlideDelimiterExp();
    });

    test("should consume the delimiter", () async {
      final text = '''




---
# This is the next slide
''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final eval = await exp.evaluate(tokens);

      expect(eval.failureMessage, isEmpty);
      expect(eval.successful, isTrue);
      expect(eval.failed, isFalse);
      expect(tokens.lineNumber, 5);
      expect(tokens.cursor, 0);
      expect(tokens.currentLine, "# This is the next slide");
    });

    test("should not consume lines when there is no delimiter", () async {
      final text = '''




---a
# This is the next slide
''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final eval = await exp.evaluate(tokens);

      expect(eval.failureMessage, isNotEmpty);
      expect(eval.successful, isFalse);
      expect(eval.failed, isTrue);
      expect(tokens.lineNumber, 0);
      expect(tokens.cursor, 0);
      expect(tokens.currentLine, "");
    });

    test("should evaluate when the delimiter is in current line", () async {
      final text = '''
---
# This is the next slide
''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final eval = await exp.evaluate(tokens);

      expect(eval.failureMessage, isEmpty);
      expect(eval.successful, isTrue);
      expect(eval.failed, isFalse);
      expect(tokens.lineNumber, 1);
      expect(tokens.cursor, 0);
      expect(tokens.currentLine, "# This is the next slide");
    });
  });
}

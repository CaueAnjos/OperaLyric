import 'package:flutter_test/flutter_test.dart';
import 'package:operalyric/services/parsers/tokenizer.dart';

void main() {
  group("TokenStream with filled sampleText", () {
    late String sampleText;
    late TokenStream tokens;

    setUp(() {
      sampleText = '''
<!-- layout: title; theme: Midnight -->
# Markdown decks
''';

      tokens = TokenStream(Stream.value(sampleText));
    });

    test("should start without any line loaded", () {
      expect(tokens.currentLine, equals(""));
      expect(tokens.hasTokens, isFalse);
      expect(tokens.peek, isNull);
      expect(tokens.consume, isNull);
      expect(tokens.lineNumber, -1);
      expect(tokens.cursor, 0);
    });

    test("peekLine should get the next line without consuming it", () async {
      await expectLater(tokens.peekLine,
          completion("<!-- layout: title; theme: Midnight -->"));
      await expectLater(tokens.peekLine,
          completion("<!-- layout: title; theme: Midnight -->"));

      expect(tokens.currentLine, equals(""));
      expect(tokens.lineNumber, equals(-1));
      expect(tokens.cursor, equals(0));
    });

    test("nextLine should get the next line and consuming it", () async {
      await expectLater(tokens.nextLine,
          completion("<!-- layout: title; theme: Midnight -->"));
      await expectLater(tokens.nextLine, completion("# Markdown decks"));

      expect(tokens.currentLine, equals("# Markdown decks"));
      expect(tokens.lineNumber, equals(1));
      expect(tokens.cursor, equals(0));
    });

    test("nextLine should tokenize the line", () async {
      await expectLater(tokens.nextLine,
          completion("<!-- layout: title; theme: Midnight -->"));

      expect(tokens.currentLine,
          equals("<!-- layout: title; theme: Midnight -->"));
      expect(tokens.hasTokens, isTrue);
      expect(tokens.lineNumber, equals(0));
      expect(tokens.cursor, equals(0));
    });

    test("hasLines should return true if there is more lines", () async {
      await expectLater(tokens.hasLines, completion(isTrue));
    });
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:OperaLyric/services/parsers/tokenizer.dart';

void main() {
  group("TokenStream parsing", () {
    late String sampleText;
    late TokenStream tokens;

    setUp(() async {
      sampleText = '''
<!-- layout: title; theme: Midnight -->
# Markdown decks
''';

      tokens = TokenStream(Stream.value(sampleText));
      await tokens.nextLine;
    });

    test("consume should consume tokens", () async {
      expect(tokens.consume.toString(), equals("<!--"));
      expect(tokens.consume.toString(), equals("layout"));

      expect(tokens.cursor, greaterThan(0));
      expect(tokens.lineNumber, equals(0));
      expect(tokens.currentLine,
          equals("<!-- layout: title; theme: Midnight -->"));
    });

    test("peek should not consume tokens when parsing line by line", () async {
      expect(tokens.peek.toString(), equals("<!--"));
      expect(tokens.peek.toString(), equals("<!--"));

      expect(tokens.cursor, equals(0));
      expect(tokens.lineNumber, equals(0));
      expect(tokens.currentLine,
          equals("<!-- layout: title; theme: Midnight -->"));
    });

    test("tokenize should continue from cursor", () async {
      expect(tokens.consume.toString(), equals("<!--"));

      final oldCursor = tokens.cursor;
      final oldLineNumber = tokens.lineNumber;
      tokens.tokenize(RegExp(r".*"));

      expect(tokens.cursor, equals(oldCursor));
      expect(tokens.lineNumber, equals(oldLineNumber));

      expect(tokens.consume.toString(),
          equals(" layout: title; theme: Midnight -->"));
    });
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:OperaLyric/services/parsers/tokenizer.dart';

void main() {
  group("TokenStream with initial gap sampleText", () {
    late String sampleText;
    late TokenStream tokens;

    setUp(() async {
      sampleText = '''





Relevant line
''';

      tokens = TokenStream(Stream.value(sampleText));
      await tokens.nextLine;
    });

    test("nextRelevantLine should not consume lines", () async {
      await expectLater(
          tokens.nextRelevantLine, completion(("Relevant line", 5)));

      expect(tokens.lineNumber, equals(0));
      expect(tokens.cursor, equals(0));
      expect(tokens.currentLine, equals(""));
    });

    test("peekRelevanteLine should not consume lines", () async {
      await expectLater(tokens.peekRelevantLine, completion("Relevant line"));

      expect(tokens.lineNumber, equals(0));
      expect(tokens.cursor, equals(0));
      expect(tokens.currentLine, equals(""));
    });

    test("goToRelevantLine should consume lines", () async {
      await expectLater(tokens.goToRelevantLine, completion("Relevant line"));

      expect(tokens.lineNumber, equals(5));
      expect(tokens.cursor, equals(0));
      expect(tokens.currentLine, equals("Relevant line"));
    });
  });
}

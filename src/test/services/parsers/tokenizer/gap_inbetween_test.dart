import 'package:flutter_test/flutter_test.dart';
import 'package:operalyric/services/parsers/tokenizer.dart';

void main() {
  group("TokenStream with gap inbetween sampleText", () {
    late String sampleText;
    late TokenStream tokens;

    setUp(() async {
      sampleText = '''
first line


next relevant line
''';

      tokens = TokenStream(Stream.value(sampleText));
      await tokens.nextLine;
    });

    test("nextRelevantLine should not consider the current line", () async {
      await expectLater(
          tokens.nextRelevantLine, completion(("next relevant line", 3)));

      expect(tokens.lineNumber, equals(0));
      expect(tokens.cursor, equals(0));
      expect(tokens.currentLine, equals("first line"));
    });

    test("peekRelevanteLine should consider the current line", () async {
      await expectLater(tokens.peekRelevantLine, completion("first line"));

      expect(tokens.lineNumber, equals(0));
      expect(tokens.cursor, equals(0));
      expect(tokens.currentLine, equals("first line"));
    });

    test("goToRelevantLine should consider the current line", () async {
      await expectLater(tokens.goToRelevantLine, completion("first line"));

      expect(tokens.lineNumber, equals(0));
      expect(tokens.cursor, equals(0));
      expect(tokens.currentLine, equals("first line"));
    });
  });
}

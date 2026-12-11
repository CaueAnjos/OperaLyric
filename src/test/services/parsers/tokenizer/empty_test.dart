import 'package:flutter_test/flutter_test.dart';
import 'package:operalyric/services/parsers/tokenizer.dart';

void main() {
  group('TokenStream with empty sampleText', () {
    late String sampleText;
    late TokenStream tokens;

    setUp(() async {
      sampleText = '';

      tokens = TokenStream(Stream.value(sampleText));
      await tokens.nextLine;
    });

    test('hasLine should return false when there is no lines', () async {
      await expectLater(tokens.hasLines, completion(isFalse));
    });

    test('hasTokens should return false when there is no tokens', () {
      expect(tokens.hasTokens, isFalse);
    });

    test('peek should return null when there is no tokens', () {
      expect(tokens.peek, isNull);

      expect(tokens.currentLine, '');
      expect(tokens.cursor, equals(0));
      expect(tokens.lineNumber, equals(-1));
    });

    test('consume should return null when there is no tokens', () async {
      expect(tokens.consume, isNull);

      expect(tokens.currentLine, '');
      expect(tokens.cursor, equals(0));
      expect(tokens.lineNumber, equals(-1));
    });

    test('peekLine should return null when there is no next line', () async {
      await expectLater(tokens.peekLine, completion(isNull));

      expect(tokens.currentLine, '');
      expect(tokens.cursor, equals(0));
      expect(tokens.lineNumber, equals(-1));
    });

    test('nextLine should return null when there is no next line', () async {
      await expectLater(tokens.nextLine, completion(isNull));

      expect(tokens.currentLine, '');
      expect(tokens.cursor, equals(0));
      expect(tokens.lineNumber, equals(-1));
    });

    test('peekRelevantLine should return null when there is no relevant lines',
        () async {
      await expectLater(tokens.peekRelevantLine, completion(isNull));

      expect(tokens.currentLine, '');
      expect(tokens.cursor, equals(0));
      expect(tokens.lineNumber, equals(-1));
    });

    test('goToRelevantLine should return null when there is no relevant lines',
        () async {
      await expectLater(tokens.goToRelevantLine, completion(isNull));

      expect(tokens.currentLine, '');
      expect(tokens.cursor, equals(0));
      expect(tokens.lineNumber, equals(-1));
    });
  });
}

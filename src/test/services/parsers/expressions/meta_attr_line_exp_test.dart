import 'package:flutter_test/flutter_test.dart';
import 'package:operalyric/services/parsers/expressions/meta_attr_line_exp.dart';
import 'package:operalyric/services/parsers/tokenizer.dart';

void main() {
  group('MetaAttibuteLineExp', () {
    late MetaAttibuteLineExp exp;

    setUp(() {
      exp = MetaAttibuteLineExp();
    });

    test('should evaluate an attrs map', () async {
      final encodedMetaAttrLine =
          '<!-- layout: title; theme: Midnight; radomAttr: 32 -->';

      final tokens = TokenStream(Stream.value(encodedMetaAttrLine));
      await tokens.nextLine;

      final attrs = await exp.evaluate(tokens);

      expect(attrs.failureMessage, isEmpty);
      expect(attrs.failed, isFalse);
      expect(attrs.successful, isTrue);
      expect(attrs.result, isNotNull);
      expect(attrs.result, {
        'layout': ['title'],
        'theme': ['Midnight'],
        'radomAttr': [32]
      });
    });

    test('should evaluate an attrs map with a mor complex case', () async {
      final encodedMetaAttrLine =
          "<!-- 'this is a hard test': 0, 1, 2,3,   4; theme: Midnight; radomAttr: 32 -->";

      final tokens = TokenStream(Stream.value(encodedMetaAttrLine));
      await tokens.nextLine;

      final attrs = await exp.evaluate(tokens);

      expect(attrs.failureMessage, isEmpty);
      expect(attrs.failed, isFalse);
      expect(attrs.successful, isTrue);
      expect(attrs.result, isNotNull);
      expect(attrs.result, {
        'this is a hard test': [0, 1, 2, 3, 4],
        'theme': ['Midnight'],
        'radomAttr': [32]
      });
    });

    test('should not evaluate an attrs map with broken line', () async {
      final encodedMetaAttrLine = 'this is something else!';

      final tokens = TokenStream(Stream.value(encodedMetaAttrLine));
      await tokens.nextLine;

      final exp = MetaAttibuteLineExp();
      final attrs = await exp.evaluate(tokens);

      expect(attrs.failureMessage, isNot(isEmpty));
      expect(attrs.failed, isTrue);
      expect(attrs.successful, isFalse);
      expect(attrs.result, isNull);
    });
  });
}

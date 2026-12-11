import 'package:flutter_test/flutter_test.dart';
import 'package:operalyric/services/parsers/expressions/title_exp.dart';
import 'package:operalyric/services/parsers/tokenizer.dart';

void main() {
  group('TitleExp', () {
    late TitleExp exp;

    setUp(() {
      exp = TitleExp();
    });

    test('should evaluate a title', () async {
      final encodedTitle = '# this is a title!';

      final tokens = TokenStream(Stream.value(encodedTitle));
      await tokens.nextLine;

      final title = await exp.evaluate(tokens);

      expect(title.failureMessage, isEmpty);
      expect(title.result, equals('this is a title!'));
      expect(title.successful, isTrue);
      expect(title.failed, isFalse);
    });

    test('should evaluate a title with multipla #', () async {
      final encodedTitle = '##### this is a title!';

      final tokens = TokenStream(Stream.value(encodedTitle));
      await tokens.nextLine;

      final title = await exp.evaluate(tokens);

      expect(title.failureMessage, isEmpty);
      expect(title.result, equals('this is a title!'));
      expect(title.successful, isTrue);
      expect(title.failed, isFalse);
    });

    test('should not evaluate a title when the title is empty', () async {
      final encodedTitle = '# ';

      final tokens = TokenStream(Stream.value(encodedTitle));
      await tokens.nextLine;

      final title = await exp.evaluate(tokens);

      expect(title.failureMessage, isNot(isEmpty));
      expect(title.result, isNull);
      expect(title.successful, isFalse);
      expect(title.failed, isTrue);
    });

    test('should not evaluate a title when the text does not start with #',
        () async {
      final encodedTitle = 'this is something else!';

      final tokens = TokenStream(Stream.value(encodedTitle));
      await tokens.nextLine;

      final title = await exp.evaluate(tokens);

      expect(title.failureMessage, isNot(isEmpty));
      expect(title.result, isNull);
      expect(title.successful, isFalse);
      expect(title.failed, isTrue);
    });
  });
}

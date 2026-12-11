import 'package:flutter_test/flutter_test.dart';
import 'package:operalyric/services/parsers/expressions/slide_exp.dart';
import 'package:operalyric/domain/entities/slide_layout.dart';
import 'package:operalyric/domain/entities/slide_theme.dart';
import 'package:operalyric/services/parsers/tokenizer.dart';

void main() {
  group('SlideExp', () {
    late SlideExp exp;

    setUp(() {
      exp = SlideExp();
    });

    test('should evaluate to slide', () async {
      final text = '''
<!-- layout: bullets; theme: Stage -->
# Hello

This is a test Slide
''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final eval = await exp.evaluate(tokens);

      expect(eval.failureMessage, isEmpty);
      expect(eval.successful, isTrue);
      expect(eval.failed, isFalse);
      expect(eval.result, isNotNull);

      expect(eval.result!.title, equals('Hello'));
      expect(eval.result!.body, equals('This is a test Slide'));
      expect(eval.result!.layout, equals(SlideLayout.bullets));
      expect(eval.result!.theme, equals(SlideTheme.stage));
    });

    test('should evaluate to slide without meta attr line', () async {
      final text = '''
# Hello

This is a test Slide
''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final eval = await exp.evaluate(tokens);

      expect(eval.failureMessage, isEmpty);
      expect(eval.successful, isTrue);
      expect(eval.failed, isFalse);
      expect(eval.result, isNotNull);

      expect(eval.result!.title, equals('Hello'));
      expect(eval.result!.body, equals('This is a test Slide'));
      expect(eval.result!.layout, equals(SlideLayout.title));
      expect(eval.result!.theme, equals(SlideTheme.stage));
    });

    test('should evaluate to slide with padding', () async {
      final text = '''





<!-- layout: bullets; theme: Stage -->
# Hello

This is a test Slide
''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final eval = await exp.evaluate(tokens);

      expect(eval.failureMessage, isEmpty);
      expect(eval.successful, isTrue);
      expect(eval.failed, isFalse);
      expect(eval.result, isNotNull);

      expect(eval.result!.title, equals('Hello'));
      expect(eval.result!.body, equals('This is a test Slide'));
      expect(eval.result!.layout, equals(SlideLayout.bullets));
      expect(eval.result!.theme, equals(SlideTheme.stage));
    });

    test(
        'should evaluate to slide with padding bettew title and meta attr line',
        () async {
      final text = '''
<!-- layout: bullets; theme: Stage -->




# Hello

This is a test Slide
''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final eval = await exp.evaluate(tokens);

      expect(eval.failureMessage, isEmpty);
      expect(eval.successful, isTrue);
      expect(eval.failed, isFalse);
      expect(eval.result, isNotNull);

      expect(eval.result!.title, equals('Hello'));
      expect(eval.result!.body, equals('This is a test Slide'));
      expect(eval.result!.layout, equals(SlideLayout.bullets));
      expect(eval.result!.theme, equals(SlideTheme.stage));
    });

    test('should evaluate to slide without body', () async {
      final text = '''
<!-- layout: bullets; theme: Stage -->
# Hello

---
This is not part of the slide
''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final eval = await exp.evaluate(tokens);

      expect(eval.failureMessage, isEmpty);
      expect(eval.successful, isTrue);
      expect(eval.failed, isFalse);
      expect(eval.result, isNotNull);

      expect(eval.result!.title, equals('Hello'));
      expect(eval.result!.body, isEmpty);
      expect(eval.result!.layout, equals(SlideLayout.bullets));
      expect(eval.result!.theme, equals(SlideTheme.stage));
    });

    test('should not evaluate to slide without title', () async {
      final text = '''
<!-- layout: bullets; theme: Stage -->

This is a test Slide
''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final eval = await exp.evaluate(tokens);

      expect(eval.failureMessage, isNotEmpty);
      expect(eval.successful, isFalse);
      expect(eval.failed, isTrue);
      expect(eval.result, isNull);
    });

    test('should not evaluate to slide out of order', () async {
      final text = '''
<!-- layout: bullets; theme: Stage -->

This is a test Slide

# This title should not be herer
''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final eval = await exp.evaluate(tokens);

      expect(eval.failureMessage, isNotEmpty);
      expect(eval.successful, isFalse);
      expect(eval.failed, isTrue);
      expect(eval.result, isNull);
    });
  });
}

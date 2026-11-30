import 'package:OperaLyric/services/parsers/expressions/slide_exp.dart';
import 'package:OperaLyric/domain/entities/slide_layout.dart';
import 'package:OperaLyric/domain/entities/slide_theme.dart';
import 'package:OperaLyric/services/parsers/tokenizer.dart';
import 'package:test/test.dart';

void main() {
  group("SlideExp", () {
    test("should evaluate to slide", () async {
      final text = '''
<!-- layout: bullets; theme: Stage -->
# Hello

This is a test Slide
''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final slideExp = SlideExp();
      final eval = await slideExp.evaluate(tokens);

      expect(eval.failureMessage, "");
      expect(eval.successful, true);
      expect(eval.failed, false);

      expect(eval.result!.title, "Hello");
      expect(eval.result!.body, "This is a test Slide");
      expect(eval.result!.layout, SlideLayout.bullets);
      expect(eval.result!.theme, SlideTheme.stage);
    });

    test("should evaluate to slide without meta attr line", () async {
      final text = '''
# Hello

This is a test Slide
''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final slideExp = SlideExp();
      final eval = await slideExp.evaluate(tokens);

      expect(eval.failureMessage, "");
      expect(eval.successful, true);
      expect(eval.failed, false);

      expect(eval.result!.title, "Hello");
      expect(eval.result!.body, "This is a test Slide");
      expect(eval.result!.layout, SlideLayout.title);
      expect(eval.result!.theme, SlideTheme.stage);
    });

    test("should evaluate to slide with padding", () async {
      final text = '''





<!-- layout: bullets; theme: Stage -->
# Hello

This is a test Slide
''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final slideExp = SlideExp();
      final eval = await slideExp.evaluate(tokens);

      expect(eval.failureMessage, "");
      expect(eval.successful, true);
      expect(eval.failed, false);

      expect(eval.result!.title, "Hello");
      expect(eval.result!.body, "This is a test Slide");
      expect(eval.result!.layout, SlideLayout.bullets);
      expect(eval.result!.theme, SlideTheme.stage);
    });

    test(
        "should evaluate to slide with padding bettew title and meta attr line",
        () async {
      final text = '''
<!-- layout: bullets; theme: Stage -->




# Hello

This is a test Slide
''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final slideExp = SlideExp();
      final eval = await slideExp.evaluate(tokens);

      expect(eval.failureMessage, "");
      expect(eval.successful, true);
      expect(eval.failed, false);

      expect(eval.result!.title, "Hello");
      expect(eval.result!.body, "This is a test Slide");
      expect(eval.result!.layout, SlideLayout.bullets);
      expect(eval.result!.theme, SlideTheme.stage);
    });

    test("should evaluate to slide without body", () async {
      final text = '''
<!-- layout: bullets; theme: Stage -->
# Hello

---
This is a test Slide
''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final slideExp = SlideExp();
      final eval = await slideExp.evaluate(tokens);

      expect(eval.failureMessage, "");
      expect(eval.successful, true);
      expect(eval.failed, false);

      expect(eval.result!.title, "Hello");
      expect(eval.result!.body, "");
      expect(eval.result!.layout, SlideLayout.bullets);
      expect(eval.result!.theme, SlideTheme.stage);
    });

    test("should not evaluate to slide without title", () async {
      final text = '''
<!-- layout: bullets; theme: Stage -->

This is a test Slide
''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final slideExp = SlideExp();
      final eval = await slideExp.evaluate(tokens);

      expect(eval.successful, false);
      expect(eval.failed, true);
    });

    test("should not evaluate to slide out of order", () async {
      final text = '''
<!-- layout: bullets; theme: Stage -->

This is a test Slide

# This title shouldn't be herer
''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final slideExp = SlideExp();
      final eval = await slideExp.evaluate(tokens);

      expect(eval.successful, false);
      expect(eval.failed, true);
    });
  });
}

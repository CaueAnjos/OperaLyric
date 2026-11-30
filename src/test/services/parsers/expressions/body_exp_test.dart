import 'package:OperaLyric/services/parsers/expressions/body_exp.dart';
import 'package:OperaLyric/services/parsers/tokenizer.dart';
import 'package:test/test.dart';

void main() {
  group("BodyExp", () {
    test("should evaluate to a body", () async {
      final text = '''
            Hello this is a body
            ''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final bodyExp = BodyExp();
      final eval = await bodyExp.evaluate(tokens);

      expect(eval.successful, true);
      expect(eval.failed, false);
      expect(eval.result, "Hello this is a body");
    });

    test("should evaluate to a body", () async {
      final text = '''
Hello this is a body

---

this is other body
''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final bodyExp = BodyExp();
      final eval = await bodyExp.evaluate(tokens);

      expect(eval.successful, true);
      expect(eval.failed, false);
      expect(eval.result, "Hello this is a body");
    });

    test("should evaluate to a body", () async {
      final text = '''
Hello this is a body

this is other body
''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final bodyExp = BodyExp();
      final eval = await bodyExp.evaluate(tokens);

      expect(eval.successful, true);
      expect(eval.failed, false);
      expect(eval.result, '''
Hello this is a body

this is other body''');
    });

    test("should evaluate to a body", () async {
      final text = '''
Hey this is
a long body
''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final bodyExp = BodyExp();
      final eval = await bodyExp.evaluate(tokens);

      expect(eval.successful, true);
      expect(eval.failed, false);
      expect(eval.result, '''
Hey this is
a long body''');
    });

    test("should evaluate to a body", () async {
      final text = '''
Hey this is
a long body
---
''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final bodyExp = BodyExp();
      final eval = await bodyExp.evaluate(tokens);

      expect(eval.successful, true);
      expect(eval.failed, false);
      expect(eval.result, '''
Hey this is
a long body''');
    });

    test("should not evaluate to a body", () async {
      final text = '''



''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final bodyExp = BodyExp();
      final eval = await bodyExp.evaluate(tokens);

      expect(eval.failureMessage, "");
      expect(eval.successful, true);
      expect(eval.failed, false);
      expect(eval.result, "");
    });

    test("should evaluate to a body", () async {
      final text = " ";

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final bodyExp = BodyExp();
      final eval = await bodyExp.evaluate(tokens);

      expect(eval.failureMessage, "");
      expect(eval.successful, true);
      expect(eval.failed, false);
      expect(eval.result, "");
    });

    test("should evaluate to a body", () async {
      final text = '''
---
''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final bodyExp = BodyExp();
      final eval = await bodyExp.evaluate(tokens);

      expect(eval.failureMessage, "");
      expect(eval.successful, true);
      expect(eval.failed, false);
      expect(eval.result, "");
    });
  });
}

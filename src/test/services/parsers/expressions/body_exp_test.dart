import 'package:flutter_test/flutter_test.dart';
import 'package:operalyric/services/parsers/expressions/body_exp.dart';
import 'package:operalyric/services/parsers/tokenizer.dart';

void main() {
  group("BodyExp", () {
    late BodyExp exp;

    setUp(() {
      exp = BodyExp();
    });

    test("should evaluate to a body with one line", () async {
      final text = '''
            Hello this is a body
            ''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final eval = await exp.evaluate(tokens);

      expect(eval.failureMessage, isEmpty);
      expect(eval.successful, isTrue);
      expect(eval.failed, isFalse);
      expect(eval.result, equals("Hello this is a body"));
    });

    test("should partialy evaluate to a body until the separator", () async {
      final text = '''
Hello this is a body

---

this is other body
''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final eval = await exp.evaluate(tokens);

      expect(eval.failureMessage, isEmpty);
      expect(eval.successful, isTrue);
      expect(eval.failed, isFalse);
      expect(eval.result, equals("Hello this is a body"));
    });

    test("should evaluate to a body including the white space", () async {
      final text = '''
Hello this is a body

this is other body
''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final eval = await exp.evaluate(tokens);

      expect(eval.failureMessage, isEmpty);
      expect(eval.successful, isTrue);
      expect(eval.failed, isFalse);
      expect(eval.result, equals('''
Hello this is a body

this is other body'''));
    });

    test("should evaluate to a multiline body", () async {
      final text = '''
Hey this is
a long body
''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final eval = await exp.evaluate(tokens);

      expect(eval.failureMessage, isEmpty);
      expect(eval.successful, isTrue);
      expect(eval.failed, isFalse);
      expect(eval.result, equals('''
Hey this is
a long body'''));
    });

    test("should evaluate to a multiline body until the separator", () async {
      final text = '''
Hey this is
a long body
---
''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final eval = await exp.evaluate(tokens);

      expect(eval.failureMessage, isEmpty);
      expect(eval.successful, isTrue);
      expect(eval.failed, isFalse);
      expect(eval.result, equals('''
Hey this is
a long body'''));
    });

    test("should evaluate to empty body when multiline empty", () async {
      final text = '''



''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final eval = await exp.evaluate(tokens);

      expect(eval.failureMessage, isEmpty);
      expect(eval.successful, isTrue);
      expect(eval.failed, isFalse);
      expect(eval.result, equals(""));
    });

    test("should evaluate to empty body when empty", () async {
      final text = "";

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final eval = await exp.evaluate(tokens);

      expect(eval.failureMessage, isEmpty);
      expect(eval.successful, isTrue);
      expect(eval.failed, isFalse);
      expect(eval.result, equals(""));
    });

    test("should evaluate to empty body when separator is immediatly seen",
        () async {
      final text = '''
---
''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final eval = await exp.evaluate(tokens);

      expect(eval.failureMessage, isEmpty);
      expect(eval.successful, isTrue);
      expect(eval.failed, isFalse);
      expect(eval.result, equals(""));
    });
  });
}

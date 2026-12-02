import 'package:flutter_test/flutter_test.dart';
import 'package:OperaLyric/services/parsers/expressions/list_exp.dart';
import 'package:OperaLyric/services/parsers/tokenizer.dart';

void main() {
  group("ListExp", () {
    late ListExp exp;

    setUp(() {
      exp = ListExp();
    });

    test("should evaluate to a list", () async {
      final text = '10, 7, then';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final eval = await exp.evaluate(tokens);

      expect(eval.failureMessage, isEmpty);
      expect(eval.successful, isTrue);
      expect(eval.failed, isFalse);
      expect(eval.result, isNotNull);
      expect(eval.result, [10, 7, "then"]);
    });

    test("should evaluate to a list when have gaps", () async {
      final text = '   10,        7   , then   ';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final eval = await exp.evaluate(tokens);

      expect(eval.failureMessage, isEmpty);
      expect(eval.successful, isTrue);
      expect(eval.failed, isFalse);
      expect(eval.result, isNotNull);
      expect(eval.result, [10, 7, "then"]);
    });

    test("should evaluate to a list with no gaps", () async {
      final text = '10,7,then';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final eval = await exp.evaluate(tokens);

      expect(eval.failureMessage, isEmpty);
      expect(eval.successful, isTrue);
      expect(eval.failed, isFalse);
      expect(eval.result, isNotNull);
      expect(eval.result, [10, 7, "then"]);
    });

    test("should not evaluate to a list with trailing ,", () async {
      final text = '10, 7, then,';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final eval = await exp.evaluate(tokens);

      expect(eval.failureMessage, isNot(isEmpty));
      expect(eval.successful, isFalse);
      expect(eval.failed, isTrue);
      expect(eval.result, isNull);
    });

    test("should not evaluate to a list with malformed list", () async {
      final text = '=10, 7, then';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final eval = await exp.evaluate(tokens);

      expect(eval.failureMessage, isNot(isEmpty));
      expect(eval.successful, isFalse);
      expect(eval.failed, isTrue);
      expect(eval.result, isNull);
    });

    test("should evaluate to an early list", () async {
      final text = '10, 7 then nothing';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final eval = await exp.evaluate(tokens);

      expect(eval.failureMessage, isEmpty);
      expect(eval.successful, isTrue);
      expect(eval.failed, isFalse);
      expect(eval.result, isNotNull);
      expect(eval.result, [10, 7]);
    });
  });
}

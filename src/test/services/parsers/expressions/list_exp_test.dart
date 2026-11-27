import 'package:OperaLyric/services/parsers/expressions/list_exp.dart';
import 'package:OperaLyric/services/parsers/tokenizer.dart';
import 'package:test/test.dart';

void main() {
  group("ListExp", () {
    test("should evaluate to a list", () async {
      final text = '10, 7, then';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final listExp = ListExp();
      final eval = await listExp.evaluate(tokens);

      expect(eval.successful, true);
      expect(eval.failed, false);
      expect(eval.result, [10, 7, "then"]);
    });

    test("should evaluate to a list", () async {
      final text = '10,        7, then';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final listExp = ListExp();
      final eval = await listExp.evaluate(tokens);

      expect(eval.successful, true);
      expect(eval.failed, false);
      expect(eval.result, [10, 7, "then"]);
    });

    test("should evaluate to a list", () async {
      final text = '10,7,then';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final listExp = ListExp();
      final eval = await listExp.evaluate(tokens);

      expect(eval.successful, true);
      expect(eval.failed, false);
      expect(eval.result, [10, 7, "then"]);
    });

    test("should evaluate to a list", () async {
      final text = '10, 7, then,';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final listExp = ListExp();
      final eval = await listExp.evaluate(tokens);

      expect(eval.successful, true);
      expect(eval.failed, false);
      expect(eval.result, [10, 7, "then"]);
    });

    test("should not evaluate to a list", () async {
      final text = '=10, 7, then';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final listExp = ListExp();
      final eval = await listExp.evaluate(tokens);

      expect(eval.successful, false);
      expect(eval.failed, true);
    });

    test("should evaluate to an early list", () async {
      final text = '10, 7 then nothing';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final listExp = ListExp();
      final eval = await listExp.evaluate(tokens);

      expect(eval.successful, true);
      expect(eval.failed, false);
      expect(eval.result, [10, 7]);
    });
  });
}

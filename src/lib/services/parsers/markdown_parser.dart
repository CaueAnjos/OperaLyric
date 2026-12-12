import 'package:operalyric/domain/entities/slide.dart';
import 'package:operalyric/services/parsers/expressions/expression.dart';
import 'package:operalyric/services/parsers/expressions/slide_exp.dart';
import 'package:operalyric/services/parsers/tokenizer.dart';
import 'package:operalyric/domain/entities/deck.dart';
import 'package:uuid/v4.dart';

abstract class MarkdownParser {
  static Future<Evaluation<Deck>> parse(Stream<String> text) async {
    final tokens = TokenStream(text);
    await tokens.nextLine;

    final slides = <Slide>[];

    while (true) {
      final slideExp = SlideExp();
      final eval = await slideExp.evaluate(tokens);
      if (eval.failed) {
        return Evaluation.error(tokens, eval.failureReason);
      }

      slides.add(eval.result!);

      if ((await tokens.nextRelevantLine).$1 == null) break;
      await tokens.goToRelevantLine;
    }

    return Evaluation.success(
      Deck(id: UuidV4().generate(), slides: slides, filePath: null),
    );
  }
}

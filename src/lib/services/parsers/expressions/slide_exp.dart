import 'package:OperaLyric/domain/entities/slide.dart';
import 'package:OperaLyric/domain/entities/slide_theme.dart';
import 'package:OperaLyric/domain/entities/slide_layout.dart';
import 'package:OperaLyric/services/parsers/expressions/body_exp.dart';
import 'package:OperaLyric/services/parsers/expressions/expression.dart';
import 'package:OperaLyric/services/parsers/expressions/meta_attr_line_exp.dart';
import 'package:OperaLyric/services/parsers/expressions/title_exp.dart';
import 'package:OperaLyric/services/parsers/tokenizer.dart';

/// Expression:
/// ```
/// <!-- layout: title; theme: Midnight -->
/// # Markdown decks
/// One file is one deck. Slides are split by a line with three dashes.
// ---
/// ```
class SlideExp extends Expression<Slide> {
  Future jumpToUsefulLine(TokenStream tokens) async {
    while (!tokens.hasTokens) {
      if (!await tokens.hasLines) {
        return Evaluation.error(tokens, "expected to see at least one line");
      }
      await tokens.nextLine;
    }
  }

  @override
  Future<Evaluation<Slide>> evaluate(TokenStream tokens) async {
    if (tokens.cursor != 0) {
      return Evaluation.error(
          tokens, "slide should be at the start of the line");
    }

    await jumpToUsefulLine(tokens);

    final metaExp = MetaAttibuteLineExp();
    final titleExp = TitleExp();
    final bodyExp = BodyExp();

    final evalMeta = await metaExp.evaluate(tokens);
    final attrs = evalMeta.result;
    if (evalMeta.successful) {
      await tokens.nextLine;
    }

    await jumpToUsefulLine(tokens);

    final evalTitle = await titleExp.evaluate(tokens);
    if (evalTitle.failed) {
      return Evaluation.error(tokens, evalTitle.failureReason);
    }
    await tokens.nextLine;
    final title = evalTitle.result!;

    final evalBody = await bodyExp.evaluate(tokens);
    if (evalBody.failed) {
      return Evaluation.error(tokens, evalBody.failureReason);
    }
    final body = evalBody.result!;

    final layout = SlideLayout.values.firstWhere(
      (e) => e.name == (attrs?["layout"]?.firstOrNull as String? ?? "title"),
      orElse: () => SlideLayout.title,
    );

    final theme = SlideTheme.fromName(attrs?["theme"]?.firstOrNull as String?);

    return Evaluation.success(
        Slide(title: title, body: body, layout: layout, theme: theme));
  }
}

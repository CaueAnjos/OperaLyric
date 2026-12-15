import 'package:material_ui/material_ui.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:operalyric/presentation/presentation.dart';

final class EditorPage extends StatelessWidget {
  const EditorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SlideEditor(),
        SizedBox(
          height: 300,
          child: DeckView(
            deck: Deck.starterDeck,
          ),
        ),
      ],
    );
  }
}

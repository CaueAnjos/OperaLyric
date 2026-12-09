import 'package:flutter/material.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:operalyric/presentation/presentation.dart';

class EditorPage extends StatelessWidget {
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

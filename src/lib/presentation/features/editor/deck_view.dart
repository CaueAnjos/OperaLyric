import 'package:flutter/material.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:operalyric/presentation/presentation.dart';

final class DeckView extends StatelessWidget {
  DeckView({
    super.key,
    required this.deck,
  });

  final Deck deck;

  final _controller = ScrollController();

  Widget _itemBuilder(BuildContext context, int i) {
    final slide = deck.slides![i];

    return SizedBox(
      key: ValueKey(slide.id),
      width: 500,
      child: SlideTile(
        slide: slide,
        index: i,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!deck.loaded) {
      return Center(
        child: Text('Do better!'),
      );
    }

    return Card.filled(
      elevation: 5.0,
      child: Padding(
        padding: EdgeInsetsDirectional.all(10),
        child: Scrollbar(
          scrollbarOrientation: ScrollbarOrientation.bottom,
          controller: _controller,
          child: ReorderableListView.builder(
            scrollController: _controller,
            scrollDirection: Axis.horizontal,
            buildDefaultDragHandles: false,
            onReorderItem: (from, to) {},
            itemBuilder: _itemBuilder,
            itemCount: deck.slides!.length,
          ),
        ),
      ),
    );
  }
}

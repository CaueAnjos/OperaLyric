import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:operalyric/presentation/presentation.dart';

final class PlaylistView extends StatelessWidget {
  const PlaylistView({super.key});

  Widget _itemBuilder(BuildContext context, int i, List<Deck> playlist) {
    final deck = playlist[i];

    return PlaylistTile(
      index: i,
      key: ValueKey(deck.id),
      title: deck.name,
      subtitle: deck.filePath!,
      present: false,
      edit: false,
      onPresent: () {
        context.read<PlaylistBloc>().add(PlaylistPresent());
      },
      onEdit: () {
        context.read<PlaylistBloc>().add(PlaylistEdit());
      },
      onRemove: () {
        context.read<PlaylistBloc>().add(PlaylistRemove(toRemove: deck.id));
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlaylistBloc, List<Deck>>(
      builder: (context, playlist) => playlist.isNotEmpty
          ? ReorderableListView.builder(
              buildDefaultDragHandles: false,
              footer: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Row(
                  children: [
                    TextButton(
                      onPressed: () {
                        context.read<PlaylistBloc>().add(PlaylistClear());
                      },
                      child: Text("Clear"),
                    ),
                    Spacer(),
                  ],
                ),
              ),
              onReorderItem: (from, to) {
                context
                    .read<PlaylistBloc>()
                    .add(PlaylistReorder(from: from, to: to));
              },
              itemCount: playlist.length,
              itemBuilder: (context, i) => _itemBuilder(context, i, playlist),
            )
          : Center(
              child: Text("Empty"),
            ),
    );
  }
}

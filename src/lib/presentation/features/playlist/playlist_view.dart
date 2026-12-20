import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:operalyric/presentation/presentation.dart';

final class PlaylistView extends StatelessWidget {
  const PlaylistView({super.key});

  Widget _itemBuilder(BuildContext context, int i, List<Deck> playlist) {
    final deck = playlist[i];
    return BlocBuilder<EditorBloc, EditorSession?>(
      key: ValueKey(deck.id),
      buildWhen: (previous, current) => previous?.editing != current?.editing,
      builder: (context, session) {
        final isEditingThis = session?.editing.filePath == deck.filePath;
        final tileDeck = isEditingThis ? session!.editing : deck;
        return PlaylistTile(index: i, deck: tileDeck, isEditing: isEditingThis);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlaylistBloc, Playlist>(
      builder: (context, playlist) => playlist.list.isNotEmpty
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
                      child: Text('Clear'),
                    ),
                    Spacer(),
                  ],
                ),
              ),
              onReorderItem: (from, to) {
                context.read<PlaylistBloc>().add(
                  PlaylistReorder(from: from, to: to),
                );
              },
              itemCount: playlist.list.length,
              itemBuilder: (context, i) =>
                  _itemBuilder(context, i, playlist.list),
            )
          : Center(child: Text('Empty')),
    );
  }
}

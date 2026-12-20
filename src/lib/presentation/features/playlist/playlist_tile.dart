import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:operalyric/presentation/presentation.dart';
import 'package:popover/popover.dart';

final class PlaylistTile extends StatelessWidget {
  const PlaylistTile({
    super.key,
    required this.index,
    required this.deck,
    this.isEditing = false,
  });

  final int index;
  final Deck deck;
  final bool isEditing;

  Future<void> _showOptions(BuildContext ctx) async {
    await showPopover<String>(
      context: ctx,
      width: 160,
      height: 100,
      direction: PopoverDirection.right,
      bodyBuilder: (context) => Material(
        type: MaterialType.transparency,
        child: Column(
          children: [
            ListTile(
              enabled: !isEditing,
              leading: const Icon(Icons.edit),
              title: const Text('Edit'),
              onTap: () {
                Navigator.pop(context);
                context.read<EditorBloc>().add(EditorOpenDeck(deck));
              },
            ),
            ListTile(
              textColor: ColorScheme.of(context).error,
              iconColor: ColorScheme.of(context).error,
              leading: const Icon(Icons.remove),
              title: const Text('Remove'),
              onTap: () {
                Navigator.pop(context);
                ctx.read<PlaylistBloc>().add(PlaylistRemove(toRemove: deck));
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tile = ListTile(
      leading: isEditing
          ? const Icon(Icons.edit)
          : const Icon(Icons.drag_indicator),
      title: Text(deck.name, overflow: TextOverflow.fade, maxLines: 1),
      subtitle: Text(
        deck.filePath ?? 'None',
        style: TextStyle(fontSize: 8),
        overflow: TextOverflow.fade,
        maxLines: 1,
      ),
    );

    return GestureDetector(
      onSecondaryTap: () async => await _showOptions(context),
      onLongPress: () async => await _showOptions(context),
      onDoubleTap: () async => await _showOptions(context),
      child: ReorderableDragStartListener(
        index: index,
        child: isEditing ? Card.outlined(child: tile) : Card(child: tile),
      ),
    );
  }
}

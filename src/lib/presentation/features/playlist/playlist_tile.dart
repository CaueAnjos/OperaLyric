import 'package:material_ui/material_ui.dart';

final class PlaylistTile extends StatefulWidget {
  const PlaylistTile({
    super.key,
    required this.index,
    required this.subtitle,
    required this.title,
    this.onEdit,
    this.onRemove,
    this.onPresent,
    this.edit = false,
    this.present = false,
  });

  final bool edit;
  final bool present;

  final VoidCallback? onEdit;
  final VoidCallback? onRemove;
  final VoidCallback? onPresent;
  final String title;
  final String subtitle;
  final int index;

  @override
  State<StatefulWidget> createState() => _PlaylistTileState();
}

final class _PlaylistTileState extends State<PlaylistTile> {
  @override
  Widget build(BuildContext context) {
    final tile = ExpansionTile(
      leading: widget.present
          ? Icon(
              Icons.monitor,
              color: ColorScheme.of(context).primary,
            )
          : Icon(Icons.drag_indicator),
      title: Text(
        widget.title,
        overflow: TextOverflow.fade,
        maxLines: 1,
      ),
      subtitle: Text(
        widget.subtitle,
        style: TextStyle(fontSize: 8),
        overflow: TextOverflow.fade,
        maxLines: 1,
      ),
      children: [
        Padding(
          padding: EdgeInsetsGeometry.symmetric(vertical: 10, horizontal: 5),
          child: Builder(builder: (context) {
            return Row(
              children: [
                TextButton.icon(
                  onPressed: widget.onEdit,
                  label: Text('Edit'),
                  icon: Icon(Icons.edit),
                ),
                TextButton.icon(
                  onPressed: widget.onRemove,
                  label: Text('Remove'),
                  icon: Icon(Icons.remove),
                ),
                Spacer(),
                FilledButton.icon(
                  onPressed: widget.onPresent,
                  label: Text('Present'),
                  icon: Icon(Icons.present_to_all),
                ),
              ],
            );
          }),
        ),
      ],
    );

    return ReorderableDragStartListener(
      index: widget.index,
      child: widget.edit ? Card.filled(child: tile) : Card(child: tile),
    );
  }
}

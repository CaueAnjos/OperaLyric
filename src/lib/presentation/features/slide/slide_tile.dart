import 'package:material_ui/material_ui.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:operalyric/presentation/presentation.dart';

final class SlideTile extends StatefulWidget {
  const SlideTile({
    super.key,
    required this.index,
    required this.slide,
    this.onEdit,
    this.onRemove,
    this.onPresent,
    this.edit = false,
    this.present = false,
  });

  final Slide slide;

  final bool edit;
  final bool present;

  final VoidCallback? onEdit;
  final VoidCallback? onRemove;
  final VoidCallback? onPresent;
  final int index;

  @override
  State<StatefulWidget> createState() => _SlideTileState();
}

final class _SlideTileState extends State<SlideTile> {
  @override
  Widget build(BuildContext context) {
    final tile = ExpansionTile(
      leading: widget.present
          ? Icon(
              Icons.monitor,
              color: ColorScheme.of(context).primary,
            )
          : Icon(Icons.drag_indicator),
      title: SlideView(slide: widget.slide),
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

import 'package:material_ui/material_ui.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:operalyric/presentation/presentation.dart';
import 'package:popover/popover.dart';

final class SlideTile extends StatefulWidget {
  const SlideTile({
    super.key,
    required this.index,
    required this.slide,
    this.onEdit,
    this.onRemove,
    this.onPresent,
    this.onDuplicate,
    this.onAddAfter,
    this.onAddBefore,
    this.edit = false,
    this.present = false,
  });

  final Slide slide;

  final bool edit;
  final bool present;

  final VoidCallback? onEdit;
  final VoidCallback? onDuplicate;
  final VoidCallback? onAddAfter;
  final VoidCallback? onAddBefore;
  final VoidCallback? onRemove;
  final VoidCallback? onPresent;
  final int index;

  @override
  State<StatefulWidget> createState() => _SlideTileState();
}

final class _SlideTileState extends State<SlideTile> {
  @override
  Widget build(BuildContext context) {
    final tile = ListTile(
      selected: widget.edit,
      leading: widget.present
          ? Icon(Icons.monitor, color: ColorScheme.of(context).primary)
          : Icon(Icons.drag_indicator),
      title: SlideView.fromSlide(widget.slide),
    );

    return GestureDetector(
      onDoubleTap: widget.onEdit,
      onSecondaryTap: () async {
        await showPopover<String>(
          context: context,
          width: 160,
          height: 224,
          bodyBuilder: (context) => Material(
            type: MaterialType.transparency,
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.edit),
                  title: const Text('Edit'),
                  onTap: () {
                    Navigator.pop(context);
                    widget.onEdit?.call();
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.add),
                  title: const Text('After'),
                  onTap: () {
                    Navigator.pop(context);
                    widget.onAddAfter?.call();
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.add),
                  title: const Text('Before'),
                  onTap: () {
                    Navigator.pop(context);
                    widget.onAddBefore?.call();
                  },
                ),
                const Divider(),
                ListTile(
                  textColor: ColorScheme.of(context).error,
                  iconColor: ColorScheme.of(context).error,
                  leading: const Icon(Icons.remove),
                  title: const Text('Remove'),
                  onTap: () {
                    Navigator.pop(context);
                    widget.onRemove?.call();
                  },
                ),
              ],
            ),
          ),
        );
      },
      child: ReorderableDragStartListener(
        index: widget.index,
        child: widget.edit ? Card.outlined(child: tile) : Card(child: tile),
      ),
    );
  }
}

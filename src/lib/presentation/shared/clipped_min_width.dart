import 'package:material_ui/material_ui.dart';

final class ClippedMinWidth extends StatelessWidget {
  const ClippedMinWidth({
    super.key,
    required this.minContentWidth,
    required this.child,
    this.alignment = Alignment.centerLeft,
  });

  final double minContentWidth;
  final Widget child;

  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final hasEnoughSpace = constraints.maxWidth >= minContentWidth;
        final width = hasEnoughSpace ? constraints.maxWidth : minContentWidth;

        return ClipRect(
          child: OverflowBox(
            alignment: alignment,
            minWidth: width,
            maxWidth: width,
            child: child,
          ),
        );
      },
    );
  }
}

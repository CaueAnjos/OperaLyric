import 'package:material_ui/material_ui.dart';
import 'package:operalyric/presentation/presentation.dart';

final class LeftDrawer extends StatelessWidget {
  const LeftDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return ClippedMinWidth(
      minContentWidth: 400,
      child: Container(
        color: ColorScheme.of(context).surfaceContainerLow,
        padding: EdgeInsetsGeometry.all(20),
        child: Column(
          children: [
            Expanded(child: PlaylistPage()),
          ],
        ),
      ),
    );
  }
}

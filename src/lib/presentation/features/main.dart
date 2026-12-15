import 'package:material_ui/material_ui.dart';
import 'package:operalyric/presentation/presentation.dart';

final class Main extends StatelessWidget {
  const Main({super.key});

  @override
  Widget build(BuildContext context) {
    return ClippedMinWidth(
      alignment: Alignment.center,
      minContentWidth: 1500,
      child: Container(
        color: ColorScheme.of(context).surface,
        padding: EdgeInsetsGeometry.all(20),
        child: Column(
          children: [
            Expanded(child: EditorPage()),
          ],
        ),
      ),
    );
  }
}

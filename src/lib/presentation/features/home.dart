import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:multi_split_view/multi_split_view.dart';
import 'package:operalyric/presentation/presentation.dart';

final class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: OperaAppBarView(
        onToggleTheme: () {
          context.read<ThemeCubit>().toggle();
        },
      ),
      body: MultiSplitViewTheme(
        data: MultiSplitViewThemeData(
          dividerPainter: DividerPainters.grooved1(
            color: ColorScheme.of(context).secondary,
            highlightedColor: ColorScheme.of(context).secondaryContainer,
          ),
        ),
        child: MultiSplitView(
          initialAreas: [
            Area(flex: 1, max: 1, builder: (context, area) => LeftDrawer()),
            Area(flex: 3, builder: (context, area) => Main()),
            Area(flex: 0, max: 1, builder: (context, area) => Draft.green()),
          ],
        ),
      ),
    );
  }
}

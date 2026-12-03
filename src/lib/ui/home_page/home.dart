import 'package:OperaLyric/ui/core/app_bar.dart' show OperaAppBar;
import 'package:OperaLyric/ui/home_page/left_drawer.dart' show LeftDrawer;
import 'package:OperaLyric/ui/core/constants.dart';
import 'package:flutter/material.dart';
import 'package:multi_split_view/multi_split_view.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<StatefulWidget> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  ThemeMode _themeMode = ThemeMode.system;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: ThemeData.from(
        colorScheme: ColorScheme.fromSeed(
          seedColor: kSecond,
          brightness: Brightness.light,
        ),
      ),
      darkTheme: ThemeData.from(
        colorScheme: ColorScheme.fromSeed(
          seedColor: kPrimary,
          brightness: Brightness.dark,
        ),
      ),
      home: Scaffold(
        appBar: OperaAppBar(
          onToggleTheme: () {
            setState(() {
              _themeMode = _themeMode == ThemeMode.dark
                  ? ThemeMode.light
                  : ThemeMode.dark;
            });
          },
        ),
        body: MultiSplitViewTheme(
          data: MultiSplitViewThemeData(
              dividerPainter: DividerPainters.grooved1(
                  color: ColorScheme.of(context).secondary,
                  highlightedColor:
                      ColorScheme.of(context).secondaryContainer)),
          child: MultiSplitView(initialAreas: [
            Area(flex: 1, max: 1, builder: (context, area) => LeftDrawer()),
            Area(flex: 3, builder: (context, area) => Draft.yellow()),
            Area(flex: 0, max: 1, builder: (context, area) => Draft.green())
          ]),
        ),
      ),
    );
  }
}

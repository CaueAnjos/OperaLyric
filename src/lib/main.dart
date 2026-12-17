import 'package:material_ui/material_ui.dart';
import 'package:operalyric/presentation/presentation.dart';

import 'bootstrap.dart';

Future<void> main() async {
  await bootstrap();

  runApp(const OperaApp());
}

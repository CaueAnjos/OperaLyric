import 'package:flutter/material.dart';
import 'package:operalyric/presentation/presentation.dart';
import 'bootstrap.dart';

Future<void> main() async {
  await bootstrap();

  runApp(const HomePage());
}
